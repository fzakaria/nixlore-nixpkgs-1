From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gpg-mdp: 0.7.4 -> 0.7.5
Date: Tue, 13 May 2025 19:30:15 +0000
Message-ID: <406832.patch.21bf349b5595@nixpkgs.nixlore.dev>
In-Reply-To: <406832@nixpkgs.nixlore.dev>
References: <406832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406832/commits/21bf349b5595c7ee868f0adb0e7c85c12a68e501
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gpg-mdp/package.nix | 48 ++++++++++++++---------------
 1 file changed, 24 insertions(+), 24 deletions(-)

diff --git a/pkgs/by-name/gp/gpg-mdp/package.nix b/pkgs/by-name/gp/gpg-mdp/package.nix
index 9e145a5fe2b1..522cbc8852df 100644
--- a/pkgs/by-name/gp/gpg-mdp/package.nix
+++ b/pkgs/by-name/gp/gpg-mdp/package.nix
@@ -1,53 +1,53 @@
 {
-  fetchurl,
-  fetchpatch,
   lib,
+  fetchFromGitHub,
   stdenv,
+  nix-update-script,
+
   ncurses,
   gnupg,
 }:
 
-let
-  version = "0.7.4";
-in
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   # mdp renamed to gpg-mdp because there is a mdp package already.
   pname = "gpg-mdp";
-  inherit version;
+  version = "0.7.5";
+
   meta = {
     homepage = "https://tamentis.com/projects/mdp/";
+    changelog = "https://github.com/tamentis/mdp/releases/tag/v${finalAttrs.version}";
     license = [ lib.licenses.isc ];
     description = "Manage your passwords with GnuPG and a text editor";
   };
-  src = fetchurl {
-    url = "https://tamentis.com/projects/mdp/files/mdp-${version}.tar.gz";
-    sha256 = "04mdnx4ccpxf9m2myy9nvpl9ma4jgzmv9bkrzv2b9affzss3r34g";
+
+  src = fetchFromGitHub {
+    owner = "tamentis";
+    repo = "mdp";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Y92y70XkUbB+lhWAzEkCB/cvfUPPKIfu0yrlCS2pKn0=";
   };
-  patches = [
-    # Pull fix pending upstream inclusion for -fno-common toolchain support:
-    #   https://github.com/tamentis/mdp/pull/9
-    (fetchpatch {
-      name = "fno-common.patch";
-      url = "https://github.com/tamentis/mdp/commit/95c77de3beb96dc7c76ff36d3f3dfb18411d7c54.patch";
-      sha256 = "1j6yvjzkx31b758yav4arhlm5ig7phl8mgx4fcwj7lm2pfvzwcsz";
-    })
-  ];
+
   buildInputs = [ ncurses ];
+
   prePatch = ''
     substituteInPlace ./configure \
-      --replace "alias echo=/bin/echo" ""
+      --replace-fail "alias echo=/bin/echo" "" \
+      --replace-fail "main()" "int main()"
 
     substituteInPlace ./src/config.c \
-      --replace "/usr/bin/gpg" "${gnupg}/bin/gpg" \
-      --replace "/usr/bin/vi" "vi"
+      --replace-fail "/usr/bin/gpg" "${lib.getExe gnupg}" \
+      --replace-fail "/usr/bin/vi" "vi"
 
     substituteInPlace ./mdp.1 \
-      --replace "/usr/bin/gpg" "${gnupg}/bin/gpg"
+      --replace-fail "/usr/bin/gpg" "${lib.getExe gnupg}"
   '';
+
   # we add symlinks to the binary and man page with the name 'gpg-mdp', in case
   # the completely unrelated program also named 'mdp' is already installed.
   postFixup = ''
     ln -s $out/bin/mdp $out/bin/gpg-mdp
     ln -s $out/share/man/man1/mdp.1.gz $out/share/man/man1/gpg-mdp.1.gz
   '';
-}
+
+  passthru.updateScript = nix-update-script { };
+})
