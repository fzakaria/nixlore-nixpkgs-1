From: "IceDBorn" <git.outsider841@simplelogin.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rpcs3: add deps for wayland support
Date: Tue, 20 Feb 2024 21:03:25 +0000
Message-ID: <290276.patch.dd4fab21c6af@nixpkgs.nixlore.dev>
In-Reply-To: <290276@nixpkgs.nixlore.dev>
References: <290276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290276/commits/dd4fab21c6af2550464174075b960fe85a9d3458
X-GitHub-Login: IceDBorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rp/rpcs3/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/rp/rpcs3/package.nix b/pkgs/by-name/rp/rpcs3/package.nix
index ef87774636b2..cad073054bf7 100644
--- a/pkgs/by-name/rp/rpcs3/package.nix
+++ b/pkgs/by-name/rp/rpcs3/package.nix
@@ -78,14 +78,14 @@ stdenv.mkDerivation {
     "-DUSE_FAUDIO=${if faudioSupport then "ON" else "OFF"}"
   ];
 
-  nativeBuildInputs = [ cmake pkg-config git wrapQtAppsHook ];
+  nativeBuildInputs = [ cmake pkg-config git wrapQtAppsHook qtwayland ];
 
   buildInputs = [
     qtbase qtmultimedia openal glew vulkan-headers vulkan-loader libpng ffmpeg
     libevdev zlib libusb1 curl wolfssl python3 pugixml flatbuffers llvm_16 libSM
   ] ++ cubeb.passthru.backendLibs
     ++ lib.optionals faudioSupport [ faudio SDL2 ]
-    ++ lib.optional waylandSupport wayland;
+    ++ lib.optional waylandSupport [ wayland qtwayland ];
 
   postInstall = ''
     # Taken from https://wiki.rpcs3.net/index.php?title=Help:Controller_Configuration
