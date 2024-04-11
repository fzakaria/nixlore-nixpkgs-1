From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] avrdude: turn on SPI support on Linux
Date: Thu, 11 Apr 2024 04:31:35 +0000
Message-ID: <303276.patch.84604bb80de8@nixpkgs.nixlore.dev>
In-Reply-To: <303276@nixpkgs.nixlore.dev>
References: <303276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303276/commits/84604bb80de8e6909df4eba2bd00ebb0ac303296
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/embedded/avrdude/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/embedded/avrdude/default.nix b/pkgs/development/embedded/avrdude/default.nix
index 68b819e38c6b..31f6f26496e2 100644
--- a/pkgs/development/embedded/avrdude/default.nix
+++ b/pkgs/development/embedded/avrdude/default.nix
@@ -26,9 +26,8 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ hidapi libusb1 libelf libftdi1 libserialport readline ];
 
-  cmakeFlags = lib.optionals docSupport [
-    "-DBUILD_DOC=ON"
-  ];
+  cmakeFlags = lib.optionals stdenv.hostPlatform.isLinux [ "-DHAVE_LINUXSPI=ON" ]
+    ++ lib.optionals docSupport [ "-DBUILD_DOC=ON" ];
 
   # dvips output references texlive in comments, resulting in a huge closure
   postInstall = lib.optionalString docSupport ''
