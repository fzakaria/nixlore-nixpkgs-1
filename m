From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] darwin.libpcap: use the macOS 15 `xnu` source release
Date: Fri, 11 Oct 2024 07:32:39 +0000
Message-ID: <347862.patch.147d957bba9e@nixpkgs.nixlore.dev>
In-Reply-To: <347862@nixpkgs.nixlore.dev>
References: <347862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347862/commits/147d957bba9efa4c4b624ff0bee19ee615576fa4
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../darwin/apple-source-releases/libpcap/package.nix | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/os-specific/darwin/apple-source-releases/libpcap/package.nix b/pkgs/os-specific/darwin/apple-source-releases/libpcap/package.nix
index 18cde19f1200..223dc3858a94 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/libpcap/package.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/libpcap/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   apple-sdk_11,
-  #  apple-sdk_15,
+  apple-sdk_15,
   bison,
   bluez,
   fetchFromGitHub,
@@ -16,15 +16,7 @@
 }:
 
 let
-  # Get it from the SDK once the 15.0 SDK is available in nixpkgs.
-  #  xnu = apple-sdk_15.sourceRelease "xnu";
-
-  xnu = fetchFromGitHub {
-    owner = "apple-oss-distributions";
-    repo = "xnu";
-    rev = "xnu-11215.1.10";
-    hash = "sha256-9cFPrWtTpCb02YrvKX1KWoExoH2VjPdOBU4dscmKL4A=";
-  };
+  xnu = apple-sdk_15.sourceRelease "xnu";
 
   privateHeaders = stdenvNoCC.mkDerivation {
     name = "libpcap-deps-private-headers";
