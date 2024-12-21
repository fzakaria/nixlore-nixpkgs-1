From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cinny-unwrapped: pin Node 20
Date: Sat, 21 Dec 2024 18:52:06 +0000
Message-ID: <367182.patch.52b3c7292e7f@nixpkgs.nixlore.dev>
In-Reply-To: <367182@nixpkgs.nixlore.dev>
References: <367182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367182/commits/52b3c7292e7f7b54048157558f8022dee8532f5b
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/cinny-unwrapped/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ci/cinny-unwrapped/package.nix b/pkgs/by-name/ci/cinny-unwrapped/package.nix
index 515638274145..35166edf8de6 100644
--- a/pkgs/by-name/ci/cinny-unwrapped/package.nix
+++ b/pkgs/by-name/ci/cinny-unwrapped/package.nix
@@ -10,6 +10,7 @@
   pango,
   stdenv,
   olm,
+  nodejs_20,
 }:
 
 buildNpmPackage rec {
@@ -23,6 +24,10 @@ buildNpmPackage rec {
     hash = "sha256-BoUQURCfEu5kocMm8T25cVl8hgZGxcxrMzQZOl2fAbY=";
   };
 
+  # canvas, a transitive dependency of cinny, fails to build with Node 22
+  # https://github.com/Automattic/node-canvas/issues/2448
+  nodejs = nodejs_20;
+
   npmDepsHash = "sha256-fDoia6evCmXZgeIKL0coRo3yunX1dfud31ROgmop2Sc=";
 
   # Fix error: no member named 'aligned_alloc' in the global namespace
