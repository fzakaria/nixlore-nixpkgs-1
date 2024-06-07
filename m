From: "MilesCranmer" <miles.cranmer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/39] force warning on implicit function declaration
Date: Fri, 07 Jun 2024 04:06:43 +0000
Message-ID: <317900.patch.42c55c14c40b@nixpkgs.nixlore.dev>
In-Reply-To: <317900@nixpkgs.nixlore.dev>
References: <317900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317900/commits/42c55c14c40b767cbbe6e7d636766ff0dd8f1f58
X-GitHub-Login: MilesCranmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/julia/generic.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/compilers/julia/generic.nix b/pkgs/development/compilers/julia/generic.nix
index 53e225cc1e24..38973afb3bc5 100644
--- a/pkgs/development/compilers/julia/generic.nix
+++ b/pkgs/development/compilers/julia/generic.nix
@@ -61,6 +61,10 @@ stdenv.mkDerivation rec {
     "JULIA_CPU_TARGET=generic;cortex-a57;thunderx2t99;carmel,clone_all;apple-m1,base(3);neoverse-512tvb,base(3)"
   ];
 
+  NIX_CFLAGS_COMPILE = [] ++ lib.optionals stdenv.isDarwin [
+    "-Wno-error=implicit-function-declaration"
+  ];
+
   # remove forbidden reference to $TMPDIR
   preFixup = ''
     for file in libcurl.so libgmpxx.so libmpfr.so; do
