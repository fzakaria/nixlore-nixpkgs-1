From: "Ganga Ram" <Ganga.Ram@tii.ae>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tetragon: 0.1.1 -> 1.2.0
Date: Mon, 06 Jan 2025 19:13:20 +0000
Message-ID: <371525.patch.cc6fdab04059@nixpkgs.nixlore.dev>
In-Reply-To: <371525@nixpkgs.nixlore.dev>
References: <371525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371525/commits/cc6fdab04059919ac95c502cfc21706bcb67cef8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ganga Ram <Ganga.Ram@tii.ae>
(cherry picked from commit 927bf0fee446a8c0574e013368fc6659ba7fc0e6)
---
 pkgs/by-name/te/tetragon/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/te/tetragon/package.nix b/pkgs/by-name/te/tetragon/package.nix
index 3806e5e56163..018c8c4f3fcd 100644
--- a/pkgs/by-name/te/tetragon/package.nix
+++ b/pkgs/by-name/te/tetragon/package.nix
@@ -11,7 +11,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tetragon";
-  version = "0.11.0";
+  version = "1.2.0";
 
   src = fetchFromGitHub {
     owner = "cilium";
@@ -41,6 +41,11 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postBuild
   '';
 
+  # For BPF compilation
+  hardeningDisable = [
+    "zerocallusedregs"
+  ];
+
   postPatch = ''
     substituteInPlace bpf/Makefile --replace '/bin/bash' '${lib.getExe bash}'
     substituteInPlace pkg/defaults/defaults.go --replace '/var/lib/tetragon/' $out/lib/tetragon/bpf/
