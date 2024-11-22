From: "Daylin Morgan" <me@dayl.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nph: fix build with nim-2.0
Date: Fri, 22 Nov 2024 09:01:17 +0000
Message-ID: <358098.patch.9fd835581085@nixpkgs.nixlore.dev>
In-Reply-To: <358098@nixpkgs.nixlore.dev>
References: <358098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358098/commits/9fd835581085b1c3040f169965fb2435d0b5d05f
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 618043c125b0e9df59ec1fad1bde46877aa8a5a8)
---
 pkgs/by-name/np/nph/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/np/nph/package.nix b/pkgs/by-name/np/nph/package.nix
index 897b84d7980a..5535ce9f4085 100644
--- a/pkgs/by-name/np/nph/package.nix
+++ b/pkgs/by-name/np/nph/package.nix
@@ -1,10 +1,16 @@
 {
   lib,
-  buildNimPackage,
   fetchFromGitHub,
+  buildNimPackage,
+  nim-2_0,
 }:
-
-buildNimPackage (finalAttrs: {
+let
+  buildNimPackage' = buildNimPackage.override {
+    # Do not build with Nim-2.2.x.
+    nim2 = nim-2_0;
+  };
+in
+buildNimPackage' (finalAttrs: {
   pname = "nph";
   version = "0.6.0";
 
