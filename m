From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] cyber: unstable-2023-09-19 -> 0-unstable-2025-12-10
Date: Thu, 10 Apr 2025 06:08:29 +0000
Message-ID: <397597.patch.13476597402d@nixpkgs.nixlore.dev>
In-Reply-To: <397597@nixpkgs.nixlore.dev>
References: <397597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397597/commits/13476597402d425de91bd6eb9e64d1b8a1af7ec3
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cy/cyber/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/cy/cyber/package.nix b/pkgs/by-name/cy/cyber/package.nix
index 651e8aed7d6d..a2e219ef6f2e 100644
--- a/pkgs/by-name/cy/cyber/package.nix
+++ b/pkgs/by-name/cy/cyber/package.nix
@@ -2,22 +2,22 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  zig_0_11,
+  zig_0_12,
 }:
 
 stdenv.mkDerivation rec {
   pname = "cyber";
-  version = "unstable-2023-09-19";
+  version = "0-unstable-2025-12-10";
 
   src = fetchFromGitHub {
     owner = "fubark";
     repo = "cyber";
-    rev = "f95cd189cf090d26542a87b1d2ced461e75fa1a7";
-    hash = "sha256-ctEd8doXMKq3L9/T+jOcWqlBQN0pVhsu9DjBXsg/u/4=";
+    rev = "2a2298d6aa12f9136b18cd85965f4a58e484f506";
+    hash = "sha256-d81z+wUIQ/KUVa+GyXbT+E8dsG8Mdt1hZW1Qe1mmAiw=";
   };
 
   nativeBuildInputs = [
-    zig_0_11.hook
+    zig_0_12.hook
   ];
 
   zigBuildFlags = [
@@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/fubark/cyber";
     license = licenses.mit;
     maintainers = with maintainers; [ figsoda ];
-    inherit (zig_0_11.meta) platforms;
+    inherit (zig_0_12.meta) platforms;
     broken = stdenv.hostPlatform.isDarwin;
   };
 }
