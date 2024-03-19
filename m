From: "John Rinehart" <johnrichardrinehart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libgpiod: support interactive mode
Date: Tue, 19 Mar 2024 22:16:36 +0000
Message-ID: <297274.patch.a6bab7d84f47@nixpkgs.nixlore.dev>
In-Reply-To: <297274@nixpkgs.nixlore.dev>
References: <297274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297274/commits/a6bab7d84f47524f702bf4653fd10f801e0f7714
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libgpiod/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libgpiod/default.nix b/pkgs/development/libraries/libgpiod/default.nix
index 519448b72e3d..8b463051dd89 100644
--- a/pkgs/development/libraries/libgpiod/default.nix
+++ b/pkgs/development/libraries/libgpiod/default.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, fetchurl, autoreconfHook, autoconf-archive, pkg-config
-, enable-tools ? true }:
+, libedit, enable-tools ? true }:
 
 stdenv.mkDerivation rec {
   pname = "libgpiod";
@@ -16,9 +16,12 @@ stdenv.mkDerivation rec {
     autoreconfHook
   ];
 
+  buildInputs = [ libedit ];
+
   configureFlags = [
     "--enable-tools=${if enable-tools then "yes" else "no"}"
     "--enable-bindings-cxx"
+    "--enable-gpioset-interactive"
   ];
 
   meta = with lib; {
