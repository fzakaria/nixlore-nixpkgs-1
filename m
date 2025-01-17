From: "Jean-Baptiste Giraudeau" <jb@giraudeau.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tts: add generic nix-update-script
Date: Fri, 17 Jan 2025 09:07:37 +0000
Message-ID: <374489.patch.ac954ff3b7dd@nixpkgs.nixlore.dev>
In-Reply-To: <374489@nixpkgs.nixlore.dev>
References: <374489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374489/commits/ac954ff3b7dda432d6497f18ad3c89b20ed347f0
X-GitHub-Login: jbgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tt/tts/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tt/tts/package.nix b/pkgs/by-name/tt/tts/package.nix
index 694d1901f376..84f4b5122465 100644
--- a/pkgs/by-name/tt/tts/package.nix
+++ b/pkgs/by-name/tt/tts/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   espeak-ng,
   tts,
+  nix-update-script,
   addBinToPathHook,
   writableTmpDirAsHomeHook,
 }:
@@ -100,9 +101,12 @@ python3.pkgs.buildPythonApplication rec {
 
   # tests get stuck when run in nixpkgs-review, tested in passthru
   doCheck = false;
-  passthru.tests.pytest = tts.overridePythonAttrs (_: {
-    doCheck = true;
-  });
+  passthru = {
+    tests.pytest = tts.overridePythonAttrs (_: {
+      doCheck = true;
+    });
+    updateScript = nix-update-script { };
+  };
 
   nativeCheckInputs =
     with python3.pkgs;
