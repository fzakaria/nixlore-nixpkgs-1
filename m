From: "Silvan Mosberger" <silvan.mosberger@moduscreate.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openssh: Enable extra tests
Date: Wed, 14 May 2025 17:19:05 +0000
Message-ID: <407077.patch.a9a90f4bada7@nixpkgs.nixlore.dev>
In-Reply-To: <407077@nixpkgs.nixlore.dev>
References: <407077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407077/commits/a9a90f4bada71cf8ca3ccff60c40edb3fdfd53d9
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/openssh/common.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/openssh/common.nix b/pkgs/tools/networking/openssh/common.nix
index 7f94a1e8408d..5fec63e06a4f 100644
--- a/pkgs/tools/networking/openssh/common.nix
+++ b/pkgs/tools/networking/openssh/common.nix
@@ -20,6 +20,7 @@
   autoreconfHook,
   zlib,
   openssl,
+  softhsm,
   libedit,
   ldns,
   pkg-config,
@@ -133,7 +134,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = false;
   enableParallelChecking = false;
-  nativeCheckInputs = [ openssl ] ++ lib.optional (!stdenv.hostPlatform.isDarwin) hostname;
+  nativeCheckInputs = [
+    openssl
+    softhsm
+  ] ++ lib.optional (!stdenv.hostPlatform.isDarwin) hostname;
   preCheck = lib.optionalString (stdenv.hostPlatform == stdenv.buildPlatform) ''
     # construct a dummy HOME
     export HOME=$(realpath ../dummy-home)
@@ -177,6 +181,10 @@ stdenv.mkDerivation (finalAttrs: {
 
     # set up NIX_REDIRECTS for direct invocations
     set -a; source ~/.ssh/environment.base; set +a
+
+    # The extra tests check PKCS#11 interactions, which softhsm emulates with software only
+    substituteInPlace regress/test-exec.sh \
+      --replace /usr/local/lib/softhsm/libsofthsm2.so ${lib.getLib softhsm}/lib/softhsm/libsofthsm2.so
   '';
   # integration tests hard to get working on darwin with its shaky
   # sandbox
@@ -188,6 +196,7 @@ stdenv.mkDerivation (finalAttrs: {
       "unit"
       "file-tests"
       "interop-tests"
+      "extra-tests"
     ];
 
   postInstall = ''
