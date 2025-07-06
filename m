From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rpi-imager: unset qt style
Date: Sun, 06 Jul 2025 22:48:36 +0000
Message-ID: <423043.patch.e93fef6a3348@nixpkgs.nixlore.dev>
In-Reply-To: <423043@nixpkgs.nixlore.dev>
References: <423043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423043/commits/e93fef6a3348961d290206d480eb8003ebba1178
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rp/rpi-imager/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/rp/rpi-imager/package.nix b/pkgs/by-name/rp/rpi-imager/package.nix
index 22acbd7b304a..273336b8235f 100644
--- a/pkgs/by-name/rp/rpi-imager/package.nix
+++ b/pkgs/by-name/rp/rpi-imager/package.nix
@@ -77,6 +77,11 @@ stdenv.mkDerivation (finalAttrs: {
       (lib.cmakeBool "ENABLE_TELEMETRY" false)
     ];
 
+  qtWrapperArgs = [
+    "--unset QT_QPA_PLATFORMTHEME"
+    "--unset QT_STYLE_OVERRIDE"
+  ];
+
   passthru = {
     tests.version = testers.testVersion {
       package = finalAttrs.finalPackage;
