From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] git: drop optional brackets
Date: Fri, 10 Jan 2025 23:24:38 +0000
Message-ID: <372784.patch.49b67490f840@nixpkgs.nixlore.dev>
In-Reply-To: <372784@nixpkgs.nixlore.dev>
References: <372784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372784/commits/49b67490f840e04446ecc967391688b74deafb9b
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/git/default.nix         | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/version-management/git/default.nix b/pkgs/applications/version-management/git/default.nix
index a28d370cf85e..ded7316167c7 100644
--- a/pkgs/applications/version-management/git/default.nix
+++ b/pkgs/applications/version-management/git/default.nix
@@ -138,20 +138,20 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
 
-  postBuild = (lib.optionalString withManual ''
+  postBuild = lib.optionalString withManual ''
     # Need to build the main Git documentation before building the
     # contrib/subtree documentation, as the latter depends on the
     # asciidoc.conf file created by the former.
     make -C Documentation
-  '') + ''
+  '' + ''
     make -C contrib/subtree all ${lib.optionalString withManual "doc"}
-  '' + (lib.optionalString perlSupport ''
+  '' + lib.optionalString perlSupport ''
     make -C contrib/diff-highlight
-  '') + (lib.optionalString osxkeychainSupport ''
+  '' + lib.optionalString osxkeychainSupport ''
     make -C contrib/credential/osxkeychain
-  '') + (lib.optionalString withLibsecret ''
+  '' + lib.optionalString withLibsecret ''
     make -C contrib/credential/libsecret
-  '');
+  '';
 
 
   ## Install
@@ -161,15 +161,15 @@ stdenv.mkDerivation (finalAttrs: {
 
   installFlags = [ "NO_INSTALL_HARDLINKS=1" ];
 
-  preInstall = (lib.optionalString osxkeychainSupport ''
+  preInstall = lib.optionalString osxkeychainSupport ''
     mkdir -p $out/bin
     ln -s $out/share/git/contrib/credential/osxkeychain/git-credential-osxkeychain $out/bin/
     rm -f $PWD/contrib/credential/osxkeychain/git-credential-osxkeychain.o
-  '') + (lib.optionalString withLibsecret ''
+  '' + lib.optionalString withLibsecret ''
     mkdir -p $out/bin
     ln -s $out/share/git/contrib/credential/libsecret/git-credential-libsecret $out/bin/
     rm -f $PWD/contrib/credential/libsecret/git-credential-libsecret.o
-  '');
+  '';
 
   postInstall =
     ''
