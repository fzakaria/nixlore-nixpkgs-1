From: "Samuel Evans-Powell" <mail@sevanspowell.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pkg-config: Fix MinGW build
Date: Thu, 07 Dec 2023 18:08:40 +0000
Message-ID: <272733.patch.476d39e877e2@nixpkgs.nixlore.dev>
In-Reply-To: <272733@nixpkgs.nixlore.dev>
References: <272733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272733/commits/476d39e877e24c53b6491205e58d308e984ce19f
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- MinGW build of pkg-config was failing due to fprintf format
errors (-Werror=format=, see
https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wformat).
  - Added "-Wno-error=format" flag to silence this error.

(cherry picked from commit 209c66f3b775f326db43cbe0c907051e800c191c)
---
 pkgs/development/tools/misc/pkg-config/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/misc/pkg-config/default.nix b/pkgs/development/tools/misc/pkg-config/default.nix
index 5da91bccc120..221e28cc8e41 100644
--- a/pkgs/development/tools/misc/pkg-config/default.nix
+++ b/pkgs/development/tools/misc/pkg-config/default.nix
@@ -35,8 +35,12 @@ stdenv.mkDerivation rec {
          "ac_cv_func_posix_getgrgid_r=yes"
        ];
 
-  # Silence "incompatible integer to pointer conversion passing 'gsize'" when building with Clang.
-  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-int-conversion";
+  env.NIX_CFLAGS_COMPILE = builtins.toString (
+    # Silence "incompatible integer to pointer conversion passing 'gsize'" when building with Clang.
+    lib.optionals stdenv.cc.isClang ["-Wno-int-conversion"] ++
+    # Silence fprintf format errors when building for Windows.
+    lib.optionals stdenv.hostPlatform.isWindows ["-Wno-error=format"]
+  );
 
   enableParallelBuilding = true;
   doCheck = true;
