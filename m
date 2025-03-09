From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xbattbar: refactor
Date: Sun, 09 Mar 2025 23:38:31 +0000
Message-ID: <388567.patch.d1b07b4644c5@nixpkgs.nixlore.dev>
In-Reply-To: <388567@nixpkgs.nixlore.dev>
References: <388567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388567/commits/d1b07b4644c57351d1688c7d2b85414bbafcf99e
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xb/xbattbar/package.nix | 37 ++++++++++++++--------------
 1 file changed, 19 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/xb/xbattbar/package.nix b/pkgs/by-name/xb/xbattbar/package.nix
index f9e2fc3a1362..5d4b7b618eff 100644
--- a/pkgs/by-name/xb/xbattbar/package.nix
+++ b/pkgs/by-name/xb/xbattbar/package.nix
@@ -4,10 +4,9 @@
   fetchgit,
   libX11,
   perl,
-  ...
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "xbattbar";
   version = "1.4.9";
 
@@ -15,22 +14,20 @@ stdenv.mkDerivation rec {
   # repository.
   src = fetchgit {
     url = "https://salsa.debian.org/debian/xbattbar.git";
-    rev = "upstream/${version}";
-    sha256 = "10w7gs0l4hzhdn38yqyr3az7n4ncmfnd6hhhly6lk5dg7k441ck6";
+    tag = "upstream/${finalAttrs.version}";
+    hash = "sha256-ZrJAyDyvlUmNpxBC06yrzBJ7vhrZY4+GbfBDQoF+h4M=";
   };
 
   buildInputs = [ libX11 ];
 
-  # The following patches are applied:
-  # - sys-by-default: remove the APM checker binary, make the sys checker
-  #   script the default. Rationale: checking battery status by /proc/apm is
-  #   extremely oldschool and does not work on NixOS, while the sysfs script
-  #   does.
+  # remove the APM checker binary, make the sys checker
+  # script the default. Rationale: checking battery status by /proc/apm is
+  # extremely oldschool and does not work on NixOS, while the sysfs script
+  # does.
+  patches = [ ./sys-by-default.patch ];
   # - perl shebang patches for acpi/sys scripts
   # - unhardcode path to checker scripts
   # - add missing return type in main function
-  patches = [ ./sys-by-default.patch ];
-
   postPatch = ''
     substituteInPlace xbattbar.c \
       --replace-fail "main(int argc" "int main(int argc"
@@ -41,19 +38,23 @@ stdenv.mkDerivation rec {
   '';
 
   installPhase = ''
-    mkdir -p $out/bin
-    mkdir -p $out/libexec
+    runHook preInstall
+
+    mkdir -p $out/{bin,libexec}
+
     install -m 0755 xbattbar $out/bin/
     install -m 0755 xbattbar-check-acpi $out/libexec/
     install -m 0755 xbattbar-check-sys $out/libexec/
+
+    runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Display battery status in X11";
     homepage = "https://salsa.debian.org/debian/xbattbar";
-    license = licenses.gpl2Plus;
-    platforms = platforms.linux;
-    maintainers = [ maintainers.q3k ];
+    license = with lib; licenses.gpl2Plus;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ q3k ];
     mainProgram = "xbattbar";
   };
-}
+})
