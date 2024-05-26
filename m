From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/16] musl: avoid $CC reference in wrappers
Date: Sun, 26 May 2024 19:09:42 +0000
Message-ID: <314920.patch.055e8b4165f8@nixpkgs.nixlore.dev>
In-Reply-To: <314920@nixpkgs.nixlore.dev>
References: <314920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314920/commits/055e8b4165f89ffbb59850886cc848adadea6976
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/musl/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/os-specific/linux/musl/default.nix b/pkgs/os-specific/linux/musl/default.nix
index eb2487936647..ece709c3bdbd 100644
--- a/pkgs/os-specific/linux/musl/default.nix
+++ b/pkgs/os-specific/linux/musl/default.nix
@@ -89,6 +89,16 @@ stdenv.mkDerivation rec {
     "--syslibdir=${placeholder "out"}/lib"
   ];
 
+  # Set variables that affect the path used by musl-gcc and musl-clang wrappers.
+  # If $CC ends with gcc, WRAPCC_GCC is set to $CC. Same for clang. Note that
+  # musl-gcc wrapper uses REALGCC environment variable at runtime if it is set.
+  # We want to avoid reference to the $CC, so we force the default values when
+  # building (see Makefile).
+  makeFlags = [
+    "WRAPCC_GCC=gcc"
+    "WRAPCC_CLANG=clang"
+  ];
+
   outputs = [ "out" "bin" "dev" ];
 
   dontDisableStatic = true;
