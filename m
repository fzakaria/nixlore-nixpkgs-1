From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ctypes_sh: fix build with GCC 14
Date: Sat, 04 Jan 2025 10:44:08 +0000
Message-ID: <370818.patch.9f0255c49ead@nixpkgs.nixlore.dev>
In-Reply-To: <370818@nixpkgs.nixlore.dev>
References: <370818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370818/commits/9f0255c49eadf637403890c08f9f6dfdd73f0072
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ct/ctypes_sh/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ct/ctypes_sh/package.nix b/pkgs/by-name/ct/ctypes_sh/package.nix
index 032edc5f7d22..686bca23d390 100644
--- a/pkgs/by-name/ct/ctypes_sh/package.nix
+++ b/pkgs/by-name/ct/ctypes_sh/package.nix
@@ -32,6 +32,10 @@ stdenv.mkDerivation rec {
     libdwarf
   ];
 
+  env = lib.optionalAttrs stdenv.cc.isGNU {
+    NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";
+  };
+
   meta = with lib; {
     description = "Foreign function interface for bash";
     mainProgram = "ctypes.sh";
