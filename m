From: =?utf-8?q?Gabriel_N=C3=BCtzi?= <gnuetzi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.attrsets: Correct wrong documentation in `getLib` (review changes)
Date: Mon, 05 Feb 2024 15:51:23 +0000
Message-ID: <286518.patch.128fde0acec2@nixpkgs.nixlore.dev>
In-Reply-To: <286518@nixpkgs.nixlore.dev>
References: <286518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286518/commits/128fde0acec210094d243ed789724a94d168d680
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/attrsets.nix | 39 +++++++++++++++++++--------------------
 1 file changed, 19 insertions(+), 20 deletions(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index 99b686918453..548d761e4475 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -1070,30 +1070,29 @@ rec {
     else concatMapStringsSep "." escapeNixIdentifier path;
 
 
-  /* Get a package output.
+  /* Get the output derivation with specific name of a package.
      If no output is found, fallback to `.out` and then to the default.
 
      Example:
-       getOutput "dev" pkgs.openssl
-       => "/nix/store/9rz8gxhzf8sw4kf2j2f1grr49w8zx5vj-openssl-1.0.1r-dev"
+       "${getOutput "man" pkgs.openssl}"
+       => "/nix/store/0kdsik7cmyyw0wihnbqalmdhl77w95yn-openssl-3.0.12-man"
 
      Type:
-       getOutput :: String -> Derivation -> String
+       getOutput :: String -> Derivation -> Derivation
   */
   getOutput = output: pkg:
     if ! pkg ? outputSpecified || ! pkg.outputSpecified
       then pkg.${output} or pkg.out or pkg
       else pkg;
 
-  /* Get a package's `bin` output.
+  /* Get a package's `bin` output derivation.
      If the output does not exist, fallback to `.out` and then to the default.
 
      Example:
-       getBin pkgs.openssl
-       => "/nix/store/9rz8gxhzf8sw4kf2j2f1grr49w8zx5vj-openssl-1.0.1r"
-
+       "${getBin pkgs.openssl}"
+       => "/nix/store/31dsrq2vv1bplkr7jdws8pikvphj4ggi-openssl-3.0.12-bin"
      Type:
-       getBin :: Derivation -> String
+       getBin :: Derivation -> Derivation
   */
   getBin = getOutput "bin";
 
@@ -1102,37 +1101,37 @@ rec {
      If the output does not exist, fallback to `.out` and then to the default.
 
      Example:
-       getLib pkgs.openssl
-       => "/nix/store/9rz8gxhzf8sw4kf2j2f1grr49w8zx5vj-openssl-1.0.1r-lib"
+       "${getLib pkgs.openssl}"
+       => "/nix/store/l65pk85mh54jd7ixyf2qkq7gw0rsczky-openssl-3.0.12"
 
      Type:
-       getLib :: Derivation -> String
+       getLib :: Derivation -> Derivation
   */
   getLib = getOutput "lib";
 
 
-  /* Get a package's `dev` output.
+  /* Get a package's `dev` output derivation.
      If the output does not exist, fallback to `.out` and then to the default.
 
      Example:
-       getDev pkgs.openssl
-       => "/nix/store/9rz8gxhzf8sw4kf2j2f1grr49w8zx5vj-openssl-1.0.1r-dev"
+       "${getDev pkgs.openssl}"
+       => "/nix/store/ca8y9b2x5fgyz5p6kvzbsajzz16vr3na-openssl-3.0.12-dev"
 
      Type:
-       getDev :: Derivation -> String
+       getDev :: Derivation -> Derivation
   */
   getDev = getOutput "dev";
 
 
-  /* Get a package's `man` output.
+  /* Get a package's `man` output derivation.
      If the output does not exist, fallback to `.out` and then to the default.
 
      Example:
-       getMan pkgs.openssl
-       => "/nix/store/9rz8gxhzf8sw4kf2j2f1grr49w8zx5vj-openssl-1.0.1r-man"
+       "${getMan pkgs.openssl}"
+       => "/nix/store/0kdsik7cmyyw0wihnbqalmdhl77w95yn-openssl-3.0.12-man"
 
      Type:
-       getMan :: Derivation -> String
+       getMan :: Derivation -> Derivation
   */
   getMan = getOutput "man";
 
