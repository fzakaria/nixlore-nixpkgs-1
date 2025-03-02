From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] televido: 0.4.0 -> 0.5.0
Date: Sun, 02 Mar 2025 20:53:11 +0000
Message-ID: <386469.patch.6a0034b2fb83@nixpkgs.nixlore.dev>
In-Reply-To: <386469@nixpkgs.nixlore.dev>
References: <386469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386469/commits/6a0034b2fb8398284f00de1599844a757ef8fb9b
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/televido/package.nix | 22 ++++++++++++++--------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/te/televido/package.nix b/pkgs/by-name/te/televido/package.nix
index 014f23f73af9..1a3e5ce4658c 100644
--- a/pkgs/by-name/te/televido/package.nix
+++ b/pkgs/by-name/te/televido/package.nix
@@ -13,23 +13,25 @@
   libadwaita,
   desktop-file-utils,
   openssl,
+  gst_all_1,
+  clapper,
 }:
 
 stdenv.mkDerivation rec {
   pname = "televido";
-  version = "0.4.0";
+  version = "0.5.0";
 
   src = fetchFromGitHub {
     owner = "d-k-bo";
     repo = "televido";
-    rev = "v${version}";
-    hash = "sha256-pMrMXRnfvpDLFkL2IqYJKRao/OF78mXUCBqBgT97+hc=";
+    tag = "v${version}";
+    hash = "sha256-9hoKX1fGjMOlvU3kNx4aLMV++k+nynDIK1UQRrw242k=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit src;
     name = "${pname}-${version}";
-    hash = "sha256-o857QBRfANkk6e/zIwc0JLpsiP2+wCb5U7Umlx4xMdI=";
+    hash = "sha256-D9gchFS5zrD1cttq/gveT7wY2Y/5hfiUrwBa7qHD9cs=";
   };
 
   nativeBuildInputs = [
@@ -47,14 +49,18 @@ stdenv.mkDerivation rec {
   buildInputs = [
     libadwaita
     desktop-file-utils
+    clapper
+    gst_all_1.gstreamer
+    gst_all_1.gst-plugins-base
+    gst_all_1.gst-libav
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Viewer for German-language public broadcasting live streams and archives";
     homepage = "https://github.com/d-k-bo/televido";
-    license = licenses.gpl3;
+    license = lib.licenses.gpl3;
     mainProgram = "televido";
-    maintainers = with maintainers; [ seineeloquenz ];
-    platforms = platforms.linux;
+    maintainers = with lib.maintainers; [ seineeloquenz ];
+    platforms = lib.platforms.linux;
   };
 }
