From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] darwin.libiconv: unconditionalize static patch
Date: Thu, 17 Oct 2024 12:38:19 +0000
Message-ID: <349275.patch.58b590d966e4@nixpkgs.nixlore.dev>
In-Reply-To: <349275@nixpkgs.nixlore.dev>
References: <349275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349275/commits/58b590d966e4f2aefcd6271b6ae63a9a8b1b3c1a
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To ensure that it doesn’t bitrot again.
---
 .../apple-source-releases/libiconv/package.nix    | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/pkgs/os-specific/darwin/apple-source-releases/libiconv/package.nix b/pkgs/os-specific/darwin/apple-source-releases/libiconv/package.nix
index 615e9b840751..0803ff7a4dad 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/libiconv/package.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/libiconv/package.nix
@@ -20,15 +20,12 @@ mkAppleDerivation (finalAttrs: {
 
   xcodeHash = "sha256-IiTqhEJIZ8JYjlpBS7ITwYlp8ndU6cehus9TIr+5LYM=";
 
-  patches =
-    lib.optionals hostPlatform.isStatic [
-      # Use gperf to implement module loading statically by looking up the module functions in the static binary.
-      ./patches/0001-Support-static-module-loading.patch
-    ]
-    ++ [
-      # Avoid out of bounds write with ISO-2022
-      ./patches/0002-Fix-ISO-2022-out-of-bounds-write-with-encoded-charac.patch
-    ];
+  patches = [
+    # Use gperf to implement module loading statically by looking up the module functions in the static binary.
+    ./patches/0001-Support-static-module-loading.patch
+    # Avoid out of bounds write with ISO-2022
+    ./patches/0002-Fix-ISO-2022-out-of-bounds-write-with-encoded-charac.patch
+  ];
 
   # Propagate `out` only when there are dylibs to link (i.e., don’t propagate when doing a static build).
   propagatedBuildOutputs = lib.optionalString (!hostPlatform.isStatic) "out";
