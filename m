From: "Reno Dakota" <paparodeo@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nextpnr: apply patch for boost >= 1.85
Date: Thu, 26 Dec 2024 19:52:10 +0000
Message-ID: <368399.patch.799c3f5195eb@nixpkgs.nixlore.dev>
In-Reply-To: <368399@nixpkgs.nixlore.dev>
References: <368399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368399/commits/799c3f5195eb386b70875e9883583d6d6878f51e
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/YosysHQ/nextpnr/commit/f085950383155a745cf2e3c0f28c468d01ff5fd7
---
 pkgs/by-name/ne/nextpnr/package.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ne/nextpnr/package.nix b/pkgs/by-name/ne/nextpnr/package.nix
index 7f49f10a5427..86117c35fa38 100644
--- a/pkgs/by-name/ne/nextpnr/package.nix
+++ b/pkgs/by-name/ne/nextpnr/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   cmake,
   boost,
   python3,
@@ -53,6 +54,14 @@ stdenv.mkDerivation rec {
 
   sourceRoot = main_src.name;
 
+  patches = [
+    (fetchpatch {
+      name = "boost-1_85-fixes.patch";
+      url = "https://github.com/YosysHQ/nextpnr/commit/f085950383155a745cf2e3c0f28c468d01ff5fd7.patch";
+      hash = "sha256-ihN3S4eeBQSrKbHrGinE/SlIY3QDytYCaO9Mtu36n6c=";
+    })
+  ];
+
   nativeBuildInputs = [
     cmake
     python3
@@ -91,7 +100,7 @@ stdenv.mkDerivation rec {
       enableGui && stdenv.hostPlatform.isDarwin
     ) "-DOPENGL_INCLUDE_DIR=${OpenGL}/Library/Frameworks");
 
-  patchPhase = with builtins; ''
+  postPatch = ''
     # use PyPy for icestorm if enabled
     substituteInPlace ./ice40/CMakeLists.txt \
       --replace ''\'''${PYTHON_EXECUTABLE}' '${icestorm.pythonInterp}'
