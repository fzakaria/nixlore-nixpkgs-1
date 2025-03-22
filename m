From: "Petr Zahradnik" <junior@zahradnik.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] modsecurity_standalone: unbreak on GCC 14, modernize
Date: Sat, 22 Mar 2025 18:37:11 +0000
Message-ID: <392172.patch.c372f06594b2@nixpkgs.nixlore.dev>
In-Reply-To: <392172@nixpkgs.nixlore.dev>
References: <392172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392172/commits/c372f06594b2289aae0f98bf207df27ec560319f
X-GitHub-Login: petrzjunior
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mo/modsecurity_standalone/package.nix     | 56 +++++++++++++++----
 1 file changed, 46 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/mo/modsecurity_standalone/package.nix b/pkgs/by-name/mo/modsecurity_standalone/package.nix
index e87cd1720579..5a1ee330d2b7 100644
--- a/pkgs/by-name/mo/modsecurity_standalone/package.nix
+++ b/pkgs/by-name/mo/modsecurity_standalone/package.nix
@@ -13,6 +13,8 @@
   luaSupport ? false,
   lua5,
   perl,
+  fetchpatch,
+  versionCheckHook,
 }:
 
 let
@@ -20,14 +22,14 @@ let
   optional = lib.optional;
 in
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "modsecurity";
-  version = "2.9.7";
+  version = "2.9.8";
 
   src = fetchFromGitHub {
     owner = "owasp-modsecurity";
     repo = "modsecurity";
-    rev = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-fJ5XeO5m5LlImAuzIvXVVWkc9awbaRI3NWWOOwGrshI=";
   };
 
@@ -56,13 +58,40 @@ stdenv.mkDerivation rec {
     "--with-lua=${luaValue}"
   ];
 
+  enableParallelBuilding = true;
+
+  env.NIX_CFLAGS_COMPILE = toString [
+    # msc_test.c:86:5: error: initialization of 'int' from 'void *' makes integer from pointer without a cast []
+    "-Wno-error=int-conversion"
+  ];
+
   outputs = [
     "out"
     "nginx"
   ];
-  # by default modsecurity's install script copies compiled output to httpd's modules folder
-  # this patch removes those lines
-  patches = [ ./Makefile.am.patch ];
+  patches = [
+    # by default modsecurity's install script copies compiled output to httpd's modules folder
+    # this patch removes those lines
+    ./Makefile.am.patch
+    # remove when 2.9.9 is released
+    (fetchpatch {
+      name = "move-id_log";
+      url = "https://github.com/owasp-modsecurity/ModSecurity/commit/149376377ecef9ecc36ee81d5b666fc0ac7e249b.patch";
+      hash = "sha256-KjQGqSBt/u9zPZY1aSIupnYHleJbsOAOk3Y2bNOyRxk=";
+    })
+    # remove when 2.9.9 is released
+    (fetchpatch {
+      name = "gcc-format-security";
+      url = "https://github.com/owasp-modsecurity/ModSecurity/commit/cddd9a7eb5585a9b3be1f9bdcadcace8f60f5808.patch";
+      hash = "sha256-H1wkZQ5bTQIRhlEvvvj7YCBi9qndRgHgKTnE9Cusq3I=";
+    })
+    # remove when 2.9.9 is released
+    (fetchpatch {
+      name = "gcc-incompatible-pointer-type";
+      url = "https://github.com/owasp-modsecurity/ModSecurity/commit/4919814a5cf0e7911f71856ed872b0e73b659a0a.patch";
+      hash = "sha256-9JzCtiLf43xw6i4NqQpok37es+kuWXZWKdJum28Hx4M=";
+    })
+  ];
 
   doCheck = true;
   nativeCheckInputs = [ perl ];
@@ -72,11 +101,18 @@ stdenv.mkDerivation rec {
     cp -R * $nginx
   '';
 
-  meta = with lib; {
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgramArg = "-v";
+  versionCheckProgram = "${placeholder "out"}/bin/mlogc";
+
+  meta = {
     description = "Open source, cross-platform web application firewall (WAF)";
-    license = licenses.asl20;
+    license = lib.licenses.asl20;
     homepage = "https://github.com/owasp-modsecurity/ModSecurity";
-    maintainers = with maintainers; [ offline ];
+    maintainers = with lib.maintainers; [ offline ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
-}
+})
