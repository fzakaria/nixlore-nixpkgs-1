From: "Josh Heinrichs" <josh.heinrichs@shopify.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git: move credential helpers to exec path
Date: Wed, 09 Oct 2024 15:31:48 +0000
Message-ID: <347515.patch.74e7f9768b19@nixpkgs.nixlore.dev>
In-Reply-To: <347515@nixpkgs.nixlore.dev>
References: <347515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347515/commits/74e7f9768b19ae1a3b75632db42b25bf1011ac5e
X-GitHub-Login: joshheinrichs-shopify
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently if the credential helpers packaged with git aren't on your
PATH, git will fail to locate them. This most notably affects git
maintanence[1] which generates systemd units / launchd agents that
invoke git directly without setting PATH. Home Manager is also able to
generate maintanence units for systemd and does not set PATH[2], meaning
credential helpers will not work without additional configuration.

Moving the credential helpers to git's exec path[3] allows git to locate
them regardless of how PATH is set, and matches the packaging of
Fedora[4] and Homebrew[5]. Typically credential helpers are not added to
PATH unless they are provided by another package separate from git (e.g.
git-credential-gcloud).

I opted to create symlinks at the old bin paths in case some users were
relying on invoking them directly. In practice I doubt this is done
much. If we want to slim down git's bin dir I think the symlinks could
be removed, and in doing so we'd better match the packaging done in
other distributions.

[1]: https://git-scm.com/docs/git-maintenance/2.47.1
[2]: https://github.com/nix-community/home-manager/blob/b6fd653ef8fbeccfd4958650757e91767a65506d/modules/programs/git.nix#L619
[3]: https://git-scm.com/docs/git/2.47.1#Documentation/git.txt---exec-pathltpathgt
[4]: https://src.fedoraproject.org/rpms/git/blob/rawhide/f/git.spec#_651
[5]: https://github.com/Homebrew/homebrew-core/blob/12120ff79ce009489b958d8271af686d74403859/Formula/g/git.rb#L112
---
 .../version-management/git/default.nix        | 20 +++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/version-management/git/default.nix b/pkgs/applications/version-management/git/default.nix
index 974d878f264b..a9c3ab1a8115 100644
--- a/pkgs/applications/version-management/git/default.nix
+++ b/pkgs/applications/version-management/git/default.nix
@@ -265,13 +265,23 @@ stdenv.mkDerivation (finalAttrs: {
 
   preInstall =
     lib.optionalString osxkeychainSupport ''
+      mkdir -p $out/libexec/git-core
+      ln -s $out/share/git/contrib/credential/osxkeychain/git-credential-osxkeychain $out/libexec/git-core/
+
+      # ideally unneeded, but added for backwards compatibility
       mkdir -p $out/bin
-      ln -s $out/share/git/contrib/credential/osxkeychain/git-credential-osxkeychain $out/bin/
+      ln -s $out/libexec/git-core/git-credential-osxkeychain $out/bin/
+
       rm -f $PWD/contrib/credential/osxkeychain/git-credential-osxkeychain.o
     ''
     + lib.optionalString withLibsecret ''
+      mkdir -p $out/libexec/git-core
+      ln -s $out/share/git/contrib/credential/libsecret/git-credential-libsecret $out/libexec/git-core/
+
+      # ideally unneeded, but added for backwards compatibility
       mkdir -p $out/bin
-      ln -s $out/share/git/contrib/credential/libsecret/git-credential-libsecret $out/bin/
+      ln -s $out/libexec/git-core/git-credential-libsecret $out/bin/
+
       rm -f $PWD/contrib/credential/libsecret/git-credential-libsecret.o
     '';
 
@@ -340,8 +350,11 @@ stdenv.mkDerivation (finalAttrs: {
     ''
     + lib.optionalString perlSupport ''
       # wrap perl commands
-      makeWrapper "$out/share/git/contrib/credential/netrc/git-credential-netrc.perl" $out/bin/git-credential-netrc \
+      makeWrapper "$out/share/git/contrib/credential/netrc/git-credential-netrc.perl" $out/libexec/git-core/git-credential-netrc \
                   --set PERL5LIB   "$out/${perlPackages.perl.libPrefix}:${perlPackages.makePerlPath perlLibs}"
+      # ideally unneeded, but added for backwards compatibility
+      ln -s $out/libexec/git-core/git-credential-netrc $out/bin/
+
       wrapProgram $out/libexec/git-core/git-cvsimport \
                   --set GITPERLLIB "$out/${perlPackages.perl.libPrefix}:${perlPackages.makePerlPath perlLibs}"
       wrapProgram $out/libexec/git-core/git-archimport \
@@ -419,7 +432,6 @@ stdenv.mkDerivation (finalAttrs: {
         ''
     )
     + lib.optionalString osxkeychainSupport ''
-      ln -s $out/share/git/contrib/credential/osxkeychain/git-credential-osxkeychain $out/libexec/git-core/
       # enable git-credential-osxkeychain on darwin if desired (default)
       mkdir -p $out/etc
       cat > $out/etc/gitconfig << EOF
