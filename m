From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qcm: 1.0.4 -> 1.0.5
Date: Mon, 26 Aug 2024 04:22:31 +0000
Message-ID: <337389.patch.f3f74e288ac5@nixpkgs.nixlore.dev>
In-Reply-To: <337389@nixpkgs.nixlore.dev>
References: <337389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337389/commits/f3f74e288ac5bebf99727736e24259c47385220f
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qc/qcm/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qc/qcm/package.nix b/pkgs/by-name/qc/qcm/package.nix
index 88ecd5770402..c3a6bd8ca47d 100644
--- a/pkgs/by-name/qc/qcm/package.nix
+++ b/pkgs/by-name/qc/qcm/package.nix
@@ -11,14 +11,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "qcm";
-  version = "1.0.4";
+  version = "1.0.5";
 
   src = fetchFromGitHub {
     owner = "hypengw";
     repo = "Qcm";
     rev = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-dwzstlmGuY8oRxxO2BPXmSCSnE7Fbp+dyYVs17HUopA=";
+    hash = "sha256-/FOT2xK01JbJbTd5AT5Dk/5EF9qUyLvPTnw8PMtHYoQ=";
   };
 
   patches = [ ./remove_cubeb_vendor.patch ];
@@ -38,6 +38,12 @@ stdenv.mkDerivation (finalAttrs: {
     cubeb
   ] ++ cubeb.passthru.backendLibs;
 
+  # Correct qml import path
+  postInstall = ''
+    mkdir $out/lib/qt-6
+    mv $out/lib/qml $out/lib/qt-6/qml
+  '';
+
   qtWrapperArgs = [
     "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath cubeb.passthru.backendLibs}"
   ];
