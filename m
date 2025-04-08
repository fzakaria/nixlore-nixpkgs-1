From: "bricked" <git@bricked.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librewolf-bin-unwrapped: add release attribute
Date: Tue, 08 Apr 2025 21:45:46 +0000
Message-ID: <397224.patch.0e2a2ff24c9d@nixpkgs.nixlore.dev>
In-Reply-To: <397224@nixpkgs.nixlore.dev>
References: <397224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397224/commits/0e2a2ff24c9d9d2a263feaa13fe18f61eaa60cc0
X-GitHub-Login: bricked-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds the `release` passthru to declare what upstream release version is used to
fetch from `releases.mozilla.org`. See
https://github.com/nix-community/home-manager/issues/6758#issuecomment-2781465236.
---
 pkgs/by-name/li/librewolf-bin-unwrapped/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/librewolf-bin-unwrapped/package.nix b/pkgs/by-name/li/librewolf-bin-unwrapped/package.nix
index 186397adb882..50e1e021636b 100644
--- a/pkgs/by-name/li/librewolf-bin-unwrapped/package.nix
+++ b/pkgs/by-name/li/librewolf-bin-unwrapped/package.nix
@@ -38,6 +38,8 @@ let
   pname = "librewolf-bin-unwrapped";
 
   version = "136.0.4-1";
+
+  release = "136.0.4";
 in
 
 stdenv.mkDerivation {
@@ -95,7 +97,7 @@ stdenv.mkDerivation {
   '';
 
   passthru = {
-    inherit binaryName;
+    inherit binaryName release;
     applicationName = "LibreWolf";
     libName = "librewolf-bin-${version}";
     ffmpegSupport = true;
