From: "misilelab" <misileminecord@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] crystal: enable interpreter only in x86_64
Date: Mon, 10 Feb 2025 09:09:41 +0000
Message-ID: <380842.patch.02790366caaf@nixpkgs.nixlore.dev>
In-Reply-To: <380842@nixpkgs.nixlore.dev>
References: <380842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380842/commits/02790366caafb570e45d99ac0ce15919db8b03be
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: misilelab <misileminecord@gmail.com>
---
 pkgs/development/compilers/crystal/default.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/compilers/crystal/default.nix b/pkgs/development/compilers/crystal/default.nix
index f22982027935..d560d7d28559 100644
--- a/pkgs/development/compilers/crystal/default.nix
+++ b/pkgs/development/compilers/crystal/default.nix
@@ -27,6 +27,8 @@
   tzdata,
   which,
   zlib,
+  # https://github.com/crystal-lang/crystal/issues/12299
+  withInterpreter ? stdenv.hostPlatform.isx86_64,
 }:
 
 # We need to keep around at least the latest version released with a stable
@@ -50,8 +52,9 @@ let
     pcre2
     libxml2
     libyaml
-    libffi
-  ];
+  ]
+  ++ lib.optionals (!stdenv.hostPlatform.isDarwin || stdenv.hostPlatform.isx86_64) [ libffi ]
+  ++ lib.optionals withInterpreter [ pcre2 ];
 
   binaryUrl =
     version: rel:
@@ -193,15 +196,16 @@ let
         zlib
         libxml2
         openssl
-        libffi
       ]
       ++ extraBuildInputs
-      ++ lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ];
+      ++ lib.optionals (!stdenv.hostPlatform.isDarwin || stdenv.hostPlatform.isx86_64) [ libffi ]
+      ++ lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ]
+      ++ lib.optionals withInterpreter [ pcre2 ];
 
       makeFlags = [
         "CRYSTAL_CONFIG_VERSION=${version}"
         "progress=1"
-        "interpreter=1"
+        "interpreter=${if withInterpreter then "1" else "0"}"
       ];
 
       LLVM_CONFIG = "${llvmPackages.llvm.dev}/bin/llvm-config";
