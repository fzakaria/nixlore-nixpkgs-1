From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/40] avrdude: depend on elfutils instead of unmaintained libelf
Date: Sat, 02 Dec 2023 01:52:26 +0000
Message-ID: <271568.patch.3c4c64bee3c0@nixpkgs.nixlore.dev>
In-Reply-To: <271568@nixpkgs.nixlore.dev>
References: <271568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271568/commits/3c4c64bee3c0ec2e6cd520031e4852f7e7051214
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See nixos/nixpkgs#271473
---
 pkgs/development/embedded/avrdude/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/embedded/avrdude/default.nix b/pkgs/development/embedded/avrdude/default.nix
index b2b3f7c3fcfe..fcd317d14d0b 100644
--- a/pkgs/development/embedded/avrdude/default.nix
+++ b/pkgs/development/embedded/avrdude/default.nix
@@ -1,12 +1,12 @@
 { lib
 , stdenv
 , fetchFromGitHub
-, cmake
 , bison
+, cmake
+, elfutils
 , flex
-, libusb-compat-0_1
-, libelf
 , libftdi1
+, libusb-compat-0_1
 , readline
   # documentation building is broken on darwin
 , docSupport ? (!stdenv.isDarwin)
@@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
     texi2html
   ];
 
-  buildInputs = [ libusb-compat-0_1 libelf libftdi1 readline ];
+  buildInputs = [ elfutils libusb-compat-0_1 libftdi1 readline ];
 
   cmakeFlags = lib.optionals docSupport [
     "-DBUILD_DOC=ON"
