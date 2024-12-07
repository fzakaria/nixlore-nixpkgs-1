From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] godspeed: unstable-2021-08-27 -> 1.0
Date: Sat, 07 Dec 2024 13:18:06 +0000
Message-ID: <362810.patch.78a67786eee4@nixpkgs.nixlore.dev>
In-Reply-To: <362810@nixpkgs.nixlore.dev>
References: <362810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362810/commits/78a67786eee4dbb39f2f39a5cf22247ded4cd580
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/godspeed/package.nix | 26 +++++++++++++-------------
 1 file changed, 13 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/go/godspeed/package.nix b/pkgs/by-name/go/godspeed/package.nix
index 2d0e4e32dea2..a86f1c9c3f21 100644
--- a/pkgs/by-name/go/godspeed/package.nix
+++ b/pkgs/by-name/go/godspeed/package.nix
@@ -1,37 +1,37 @@
-{ stdenv
-, lib
-, buildGoModule
-, fetchFromGitHub
-, libpcap
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+  libpcap,
 }:
 
 buildGoModule rec {
   pname = "godspeed";
-  version = "unstable-2021-08-27";
+  version = "1.0";
 
   src = fetchFromGitHub {
     owner = "redcode-labs";
     repo = "GodSpeed";
-    rev = "c02b184ab0fd304d1bd8cbe1566a3d3de727975e";
-    sha256 = "sha256-y/mCfNWe5ShdxEz8IUQ8zUzgVkUy/+5lX6rcJ3r6KoI=";
+    rev = "refs/tags/${version}";
+    hash = "sha256-y/mCfNWe5ShdxEz8IUQ8zUzgVkUy/+5lX6rcJ3r6KoI=";
   };
 
   vendorHash = "sha256-DCDAuKvov4tkf77nJNo9mQU/bAeQasp4VBQRtLX+U6c=";
 
-  buildInputs = [
-    libpcap
-  ];
+  buildInputs = [ libpcap ];
 
   postFixup = ''
     mv $out/bin/GodSpeed $out/bin/${pname}
   '';
 
   meta = with lib; {
-    broken = stdenv.hostPlatform.isDarwin;
     description = "Manager for reverse shells";
     homepage = "https://github.com/redcode-labs/GodSpeed";
-    license = with licenses; [ mit ];
+    changelog = "https://github.com/redcode-labs/GodSpeed/releases/tag/${version}";
+    license = licenses.mit;
     maintainers = with maintainers; [ fab ] ++ teams.redcodelabs.members;
     mainProgram = "godspeed";
+    broken = stdenv.hostPlatform.isDarwin;
   };
 }
