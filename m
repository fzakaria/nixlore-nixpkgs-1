From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/40] darwin."10.13.6".xnu: Raise SDK and HOST_OS versions
Date: Fri, 08 Dec 2023 22:33:40 +0000
Message-ID: <273017.patch.8a1897b7e960@nixpkgs.nixlore.dev>
In-Reply-To: <273017@nixpkgs.nixlore.dev>
References: <273017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273017/commits/8a1897b7e9608462691f177ca96ba5012954a55e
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
index 28594f2b18d2..f0601555775c 100644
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
