From: "Morgan Helton" <mhelton@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sunshine: use cuda compatible libstdc++ when building with cuda support
Date: Thu, 07 Mar 2024 02:34:39 +0000
Message-ID: <293938.patch.56aeedf456e6@nixpkgs.nixlore.dev>
In-Reply-To: <293938@nixpkgs.nixlore.dev>
References: <293938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293938/commits/56aeedf456e676d46af2595c3f66de9cf95f2cdd
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sunshine/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/sunshine/default.nix b/pkgs/servers/sunshine/default.nix
index 331770a565d5..0d13a83686f1 100644
--- a/pkgs/servers/sunshine/default.nix
+++ b/pkgs/servers/sunshine/default.nix
@@ -43,7 +43,10 @@
 , cudaSupport ? config.cudaSupport
 , cudaPackages ? {}
 }:
-stdenv.mkDerivation rec {
+let
+  stdenv' = if cudaSupport then cudaPackages.backendStdenv else stdenv;
+in
+stdenv'.mkDerivation rec {
   pname = "sunshine";
   version = "0.21.0";
 
