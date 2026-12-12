From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libraw: add patch for CVE-2026-135167
Date: Sat, 12 Dec 2026 13:43:59 +0000
Message-ID: <601353.patch.8bf19294247c@nixpkgs.nixlore.dev>
In-Reply-To: <601353@nixpkgs.nixlore.dev>
References: <601353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601353/commits/8bf19294247cd5cc223ef4b3ab43045faf3b90b6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 585dfeded17d0b615cd6a51205f2bcfb46d1d219)
---
 pkgs/by-name/li/libraw/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/li/libraw/package.nix b/pkgs/by-name/li/libraw/package.nix
index 7923d64d7e00..c2f10143b670 100644
--- a/pkgs/by-name/li/libraw/package.nix
+++ b/pkgs/by-name/li/libraw/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch2,
   autoreconfHook,
   lcms2,
   pkg-config,
@@ -39,6 +40,14 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
+  patches = [
+    (fetchpatch2 {
+      name = "CVE-2026-135167";
+      url = "https://github.com/LibRaw/LibRaw/commit/d270dbf557ff1f68757e1b93a84b91c3c1a13ce7.patch?full_index=1";
+      hash = "sha256-1bkUNgeZzDVMHEzX/R5Cg4EDpG2+5MkZpZLFUh9VO5A=";
+    })
+  ];
+
   postPatch = lib.optionalString stdenv.hostPlatform.isFreeBSD ''
     substituteInPlace libraw*.pc.in --replace-fail -lstdc++ ""
   '';
