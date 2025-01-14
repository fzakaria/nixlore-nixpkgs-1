From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 023/100] arouteserver: disable copyright year test
Date: Tue, 14 Jan 2025 05:37:05 +0000
Message-ID: <373641.patch.1e23a08b8f54@nixpkgs.nixlore.dev>
In-Reply-To: <373641@nixpkgs.nixlore.dev>
References: <373641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373641/commits/1e23a08b8f548e24b1a25fc39dfd364cddd3f95e
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 81e43efe2804065aef1e3e18d7b7bceb79aa787c)
---
 pkgs/by-name/ar/arouteserver/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ar/arouteserver/package.nix b/pkgs/by-name/ar/arouteserver/package.nix
index 99c976e8ec71..19f6df88a431 100644
--- a/pkgs/by-name/ar/arouteserver/package.nix
+++ b/pkgs/by-name/ar/arouteserver/package.nix
@@ -48,6 +48,11 @@ python3Packages.buildPythonPackage rec {
 
   pytestFlagsArray = [ "tests/static" ];
 
+  disabledTests = [
+    # disable copyright year check of files
+    "current_year"
+  ];
+
   meta = {
     description = "Automatically build (and test) feature-rich configurations for BGP route servers";
     mainProgram = "arouteserver";
