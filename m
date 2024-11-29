From: "QuincePie" <flaky@quincepie.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cdxgen: 10.10.4 -> 11.0.3
Date: Fri, 29 Nov 2024 06:54:30 +0000
Message-ID: <360060.patch.8e21c350c932@nixpkgs.nixlore.dev>
In-Reply-To: <360060@nixpkgs.nixlore.dev>
References: <360060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360060/commits/8e21c350c9321a863bbb5fbce05d1698bd9fadfa
X-GitHub-Login: Quince-Pie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cd/cdxgen/package.nix | 28 +++++++++++++++++-----------
 1 file changed, 17 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/cd/cdxgen/package.nix b/pkgs/by-name/cd/cdxgen/package.nix
index 8909dab33951..bcca4ac226ed 100644
--- a/pkgs/by-name/cd/cdxgen/package.nix
+++ b/pkgs/by-name/cd/cdxgen/package.nix
@@ -1,9 +1,10 @@
 {
+  cctools,
   fetchFromGitHub,
   lib,
   makeWrapper,
-  nodejs,
   node-gyp,
+  nodejs,
   pnpm_9,
   python3,
   stdenv,
@@ -12,26 +13,31 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cdxgen";
-  version = "10.10.4";
+  version = "11.0.3";
 
   src = fetchFromGitHub {
     owner = "CycloneDX";
     repo = "cdxgen";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-5FxH9cAJ9FoSn1euimKOvxlAEny+LUqj/EH80+l1v04=";
+    hash = "sha256-H83HEiBdXBIhSR18EtYcQey6aXy8URSjpeNVEs3UBm8=";
   };
 
-  nativeBuildInputs = [
-    makeWrapper
-    nodejs
-    node-gyp # required for sqlite3 bindings
-    pnpm_9.configHook
-    python3 # required for sqlite3 bindings
-  ] ++ lib.optional stdenv.hostPlatform.isDarwin [ xcbuild ];
+  nativeBuildInputs =
+    [
+      makeWrapper
+      nodejs
+      node-gyp # required for sqlite3 bindings
+      pnpm_9.configHook
+      python3 # required for sqlite3 bindings
+    ]
+    ++ lib.optional stdenv.hostPlatform.isDarwin [
+      xcbuild
+      cctools.libtool
+    ];
 
   pnpmDeps = pnpm_9.fetchDeps {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-GdFU8mx9H3daxziprIOQWZWEBcz9y9Qk88sus838Xlk=";
+    hash = "sha256-7NrDYd4H0cPQs8w4lWlB0BhqcYZVo6/9zf0ujPjBzsE=";
   };
 
   buildPhase = ''
