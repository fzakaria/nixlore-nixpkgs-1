From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] svt-av1: limit x86_64-specific dependencies
Date: Sun, 23 Feb 2025 00:16:55 +0000
Message-ID: <384375.patch.553b82a349c3@nixpkgs.nixlore.dev>
In-Reply-To: <384375@nixpkgs.nixlore.dev>
References: <384375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384375/commits/553b82a349c3cd8250e950b4ce1b5435cf7a0f2d
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sv/svt-av1/package.nix | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sv/svt-av1/package.nix b/pkgs/by-name/sv/svt-av1/package.nix
index b31b50bf46a3..6103a94c1c7b 100644
--- a/pkgs/by-name/sv/svt-av1/package.nix
+++ b/pkgs/by-name/sv/svt-av1/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitLab,
+  fetchpatch2,
   gitUpdater,
   cmake,
   nasm,
@@ -22,12 +23,22 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-WS9awjnJV0ok6ePlLcpHPAr2gsZjbZcdFSDEmyx7vwk=";
   };
 
-  nativeBuildInputs = [
-    cmake
-    nasm
+  patches = [
+    (fetchpatch2 {
+      url = "https://gitlab.com/AOMediaCodec/SVT-AV1/-/commit/ec699561b51f3204e2df6d4c2578eea1f7bd52be.patch?full_index=1";
+      hash = "sha256-QVdvqWWT5tlNKBX9pQJwWgaOq+wNkYiBJTSeytRxrwo=";
+    })
   ];
 
-  buildInputs = [
+  nativeBuildInputs =
+    [
+      cmake
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isx86_64 [
+      nasm
+    ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isx86_64 [
     cpuinfo
   ];
 
