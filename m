From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] asleap: modernize
Date: Tue, 05 Nov 2024 18:11:49 +0000
Message-ID: <353881.patch.304aa23ba284@nixpkgs.nixlore.dev>
In-Reply-To: <353881@nixpkgs.nixlore.dev>
References: <353881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353881/commits/304aa23ba284f6b33b09673473350959af6ec26b
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7c1cc43d50ec4d51004ffa815341ab4a33010730)
---
 pkgs/tools/networking/asleap/default.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/networking/asleap/default.nix b/pkgs/tools/networking/asleap/default.nix
index fc7dbb54ace5..a090dc97eece 100644
--- a/pkgs/tools/networking/asleap/default.nix
+++ b/pkgs/tools/networking/asleap/default.nix
@@ -7,13 +7,13 @@
   libxcrypt,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "asleap";
   version = "unstable-2021-06-20";
 
   src = fetchFromGitHub {
     owner = "zackw";
-    repo = pname;
+    repo = "asleap";
     rev = "eb3bd42098cba42b65f499c9d8c73d890861b94f";
     sha256 = "sha256-S6jS0cg9tHSfmP6VHyISkXJxczhPx3HDdxT46c+YmE8=";
   };
@@ -25,14 +25,18 @@ stdenv.mkDerivation rec {
   ];
 
   installPhase = ''
+    runHook preInstall
+
     install -Dm755 asleap $out/bin/asleap
     install -Dm755 genkeys $out/bin/genkeys
+
+    runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/zackw/asleap";
     description = "Recovers weak LEAP and PPTP passwords";
-    license = licenses.gpl2Only;
-    maintainers = with maintainers; [ pyrox0 ];
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ pyrox0 ];
   };
 }
