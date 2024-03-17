From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/72] binutils: fix linker error on freebsd/llvm17
Date: Sun, 17 Mar 2024 07:48:25 +0000
Message-ID: <296581.patch.e50b523bde1d@nixpkgs.nixlore.dev>
In-Reply-To: <296581@nixpkgs.nixlore.dev>
References: <296581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296581/commits/e50b523bde1d5b3349fe8bd1b6ea0366ba2896da
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/binutils/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/tools/misc/binutils/default.nix b/pkgs/development/tools/misc/binutils/default.nix
index 8ae0f2b790ec..1cd1808a7c29 100644
--- a/pkgs/development/tools/misc/binutils/default.nix
+++ b/pkgs/development/tools/misc/binutils/default.nix
@@ -176,6 +176,10 @@ stdenv.mkDerivation (finalAttrs: {
     else if stdenv.cc.isGNU
     then "-static-libgcc"
     else "";
+  # https://github.com/freebsd/freebsd-ports/blob/ea307f60573edaffb8152c7ab9ab668a4a8785c7/devel/binutils/Makefile#L44-L46
+  env.NIX_LDFLAGS = lib.optionalString
+    (stdenv.hostPlatform.isFreeBSD && stdenv.cc.isClang && lib.versionAtLeast stdenv.cc.version "17")
+    "--undefined-version";
 
   hardeningDisable = [ "format" "pie" ];
 
