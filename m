From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] avisynthplus: 3.7.3 -> 3.7.4
Date: Tue, 25 Mar 2025 19:23:42 +0000
Message-ID: <393175.patch.12d78c586a80@nixpkgs.nixlore.dev>
In-Reply-To: <393175@nixpkgs.nixlore.dev>
References: <393175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393175/commits/12d78c586a80f34caab1a6508391cd017328e17c
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/av/avisynthplus/package.nix | 29 +++++++++++++-----------
 1 file changed, 16 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/av/avisynthplus/package.nix b/pkgs/by-name/av/avisynthplus/package.nix
index 41f5a2ac4fc3..5c8c31bba877 100644
--- a/pkgs/by-name/av/avisynthplus/package.nix
+++ b/pkgs/by-name/av/avisynthplus/package.nix
@@ -4,34 +4,37 @@
   fetchFromGitHub,
   testers,
   cmake,
+  pkg-config,
   gitUpdater,
-  fetchpatch,
   libdevil,
+  soundtouch,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "avisynthplus";
-  version = "3.7.3";
+  version = "3.7.4";
 
   src = fetchFromGitHub {
     owner = "AviSynth";
     repo = "AviSynthPlus";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-v/AErktcegdrwxDbD0DZ/ZAxgaZmkZD+qxR3EPFsT08=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-M+F7bUSlH6kAyQLCq0RxmaE19RqHPPleTMyRuz5zqPg=";
   };
 
-  patches = [
-    # Remove after next release
-    (fetchpatch {
-      name = "fix-absolute-path.patch";
-      url = "https://github.com/AviSynth/AviSynthPlus/commit/818983691e962ec3e590fcad07032f8a139a6b16.patch";
-      hash = "sha256-4yUOnjtOroX+bhNUKbYz/giKaslzYdwPaaJWNkrTBr4=";
-    })
+  buildInputs = [
+    libdevil
+    soundtouch
   ];
 
-  buildInputs = [ libdevil ];
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
 
-  nativeBuildInputs = [ cmake ];
+  outputs = [
+    "out"
+    "dev"
+  ];
 
   passthru = {
     updateScript = gitUpdater { rev-prefix = "v"; };
