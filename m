From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] darwin."10.13.6".xnu: Raise SDK and HOST_OS versions
Date: Fri, 08 Dec 2023 22:31:18 +0000
Message-ID: <273016.patch.56e36827b69e@nixpkgs.nixlore.dev>
In-Reply-To: <273016@nixpkgs.nixlore.dev>
References: <273016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273016/commits/56e36827b69e47874359db4b0c99b3ae5ca86b41
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need to raise the `HOST_OS_VERSION` to at least `10.12` according to
an `ld` warning. Since we're bumping anyway I don't see a good reason
not to bump these all the way to the source releases we'll be packaging.
---
 pkgs/os-specific/darwin/apple-source-releases/xnu/10.13.6.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/darwin/apple-source-releases/xnu/10.13.6.nix b/pkgs/os-specific/darwin/apple-source-releases/xnu/10.13.6.nix
index 3e8fe92b4109..7d4a820295d8 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/xnu/10.13.6.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/xnu/10.13.6.nix
@@ -53,7 +53,7 @@ appleDerivation' (if headersOnly then stdenvNoCC else stdenv) (
   '';
 
   PLATFORM = "MacOSX";
-  SDKVERSION = "10.11";
+  SDKVERSION = "10.13.6";
   CC = "${stdenv.cc.targetPrefix or ""}cc";
   CXX = "${stdenv.cc.targetPrefix or ""}c++";
   MIG = "mig";
@@ -63,7 +63,7 @@ appleDerivation' (if headersOnly then stdenvNoCC else stdenv) (
   NM = "${stdenv.cc.bintools.targetPrefix or ""}nm";
   UNIFDEF = "unifdef";
   DSYMUTIL = "dsymutil";
-  HOST_OS_VERSION = "10.10";
+  HOST_OS_VERSION = "10.13.6";
   HOST_CC = "${buildPackages.stdenv.cc.targetPrefix or ""}cc";
   HOST_FLEX = "flex";
   HOST_BISON = "bison";
