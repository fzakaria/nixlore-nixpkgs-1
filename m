From: "Polyfloyd" <floyd@polyfloyd.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] proftpd: 1.3.9e -> 1.3.9f (#599396)
Date: Fri, 11 Dec 2026 17:32:24 +0000
Message-ID: <600924.patch.c96b2434d613@nixpkgs.nixlore.dev>
In-Reply-To: <600924@nixpkgs.nixlore.dev>
References: <600924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600924/commits/c96b2434d613e69970bc2a66e4650ade9114a684
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
(cherry picked from commit 76ea8591eb9d2459f4bcb2859df3c5d2a6d9c2fd)
---
 pkgs/by-name/pr/proftpd/package.nix | 13 +++----------
 1 file changed, 3 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/pr/proftpd/package.nix b/pkgs/by-name/pr/proftpd/package.nix
index f3845ec98b27..6e2eeba3fde6 100644
--- a/pkgs/by-name/pr/proftpd/package.nix
+++ b/pkgs/by-name/pr/proftpd/package.nix
@@ -2,7 +2,6 @@
   stdenv,
   lib,
   fetchFromGitHub,
-  fetchpatch,
   libcap,
   libsodium,
   openssl,
@@ -20,22 +19,16 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "proftpd";
-  version = "1.3.9e";
+  version = "1.3.9f";
 
   src = fetchFromGitHub {
     owner = "proftpd";
     repo = "proftpd";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-TdPdZHQt6H58s/MblgWs2Dd4r8dgL09cC3hk77nkkQM=";
+    hash = "sha256-fTGkoq+jdzXkg+BNSGcnfg/5j3ULaQsxMuq91H+fNtA=";
   };
 
-  patches = [
-    ./no-install-user.patch
-    (fetchpatch {
-      url = "https://github.com/proftpd/proftpd/commit/933abc9ae115ffc59e4b2a98495ec267bf341d23.diff?full_index=1";
-      hash = "sha256-f7TFjKX1/q1YFA1q2/K4KB+LPDaFGkyf75f6vjLDkXA=";
-    })
-  ];
+  patches = [ ./no-install-user.patch ];
 
   strictDeps = true;
   enableParallelBuilding = true;
