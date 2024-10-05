From: "Josh Heinrichs" <josh.heinrichs@shopify.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git: move credential helpers to exec path
Date: Sat, 05 Oct 2024 01:06:38 +0000
Message-ID: <346556.patch.2a203c08f1bb@nixpkgs.nixlore.dev>
In-Reply-To: <346556@nixpkgs.nixlore.dev>
References: <346556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346556/commits/2a203c08f1bb40629d8abf2253958aea45b6eeb3
X-GitHub-Login: joshheinrichs-shopify
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If git-credential-osxkeychain isn't on your PATH, git will fail to find
it. Moving it to git's exec path[1] allows it to be located more
reliably. In other distributions such as Fedora[2] and Homebrew[3],
credential helpers are not added to the user's PATH unless they are
supplied by another package (e.g. git-credential-gcloud).

If there are concerns that people may be relying on referencing these
binaries directly we can add symlinks in bin for backwards
compatibility, but that's unlikely and easy to address.

[1]: https://git-scm.com/docs/git/2.46.0#Documentation/git.txt---exec-pathltpathgt
[2]: https://src.fedoraproject.org/rpms/git/blob/rawhide/f/git.spec#_651
[3]: https://github.com/Homebrew/homebrew-core/blob/12120ff79ce009489b958d8271af686d74403859/Formula/g/git.rb#L112
---
 pkgs/applications/version-management/git/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/version-management/git/default.nix b/pkgs/applications/version-management/git/default.nix
index 3c87a6d8e5df..d7da5907c786 100644
--- a/pkgs/applications/version-management/git/default.nix
+++ b/pkgs/applications/version-management/git/default.nix
@@ -157,12 +157,12 @@ stdenv.mkDerivation (finalAttrs: {
   installFlags = [ "NO_INSTALL_HARDLINKS=1" ];
 
   preInstall = (lib.optionalString osxkeychainSupport ''
-    mkdir -p $out/bin
-    ln -s $out/share/git/contrib/credential/osxkeychain/git-credential-osxkeychain $out/bin/
+    mkdir -p $out/libexec/git-core
+    ln -s $out/share/git/contrib/credential/osxkeychain/git-credential-osxkeychain $out/libexec/git-core/
     rm -f $PWD/contrib/credential/osxkeychain/git-credential-osxkeychain.o
   '') + (lib.optionalString withLibsecret ''
-    mkdir -p $out/bin
-    ln -s $out/share/git/contrib/credential/libsecret/git-credential-libsecret $out/bin/
+    mkdir -p $out/libexec/git-core
+    ln -s $out/share/git/contrib/credential/libsecret/git-credential-libsecret $out/libexec/git-core/
     rm -f $PWD/contrib/credential/libsecret/git-credential-libsecret.o
   '');
 
@@ -221,7 +221,7 @@ stdenv.mkDerivation (finalAttrs: {
       ln -s $out/share/git/contrib/git-jump/git-jump $out/bin/git-jump
     '' + lib.optionalString perlSupport ''
       # wrap perl commands
-      makeWrapper "$out/share/git/contrib/credential/netrc/git-credential-netrc.perl" $out/bin/git-credential-netrc \
+      makeWrapper "$out/share/git/contrib/credential/netrc/git-credential-netrc.perl" $out/libexec/git-core/git-credential-netrc \
                   --set PERL5LIB   "$out/${perlPackages.perl.libPrefix}:${perlPackages.makePerlPath perlLibs}"
       wrapProgram $out/libexec/git-core/git-cvsimport \
                   --set GITPERLLIB "$out/${perlPackages.perl.libPrefix}:${perlPackages.makePerlPath perlLibs}"
