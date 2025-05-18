From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openssl: Load config from /etc
Date: Sun, 18 May 2025 20:27:23 +0000
Message-ID: <408490.patch.3b95561cb06f@nixpkgs.nixlore.dev>
In-Reply-To: <408490@nixpkgs.nixlore.dev>
References: <408490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408490/commits/3b95561cb06fdd0d1416ea70e907cede3f916779
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

649646d7b7c0a1a1e73db221dae8533771918d39 extracted configs into
a separate `etc` output so that the hardcoded config path does
not pull in the whole `out` output when doing static builds.

However, it would be even better if the static build of openssl
did not refer to any store paths. Then, the final program package
output would be fully self-contained.

One way to achieve that would be having `pkgsStatic.openssl` propagate
a setup hook that would copy the contents of `${openssl}/etc/openssl`
to the statically built program package output, and replace all references
to the `openssldir` with `$out/etc/openssl`.

This patch chooses a different method. The config files are now
loaded from global system-wide `/etc`, unless an `conf` flag
is explicitly provided. As a result there is no longer a store
path reference for the config. When the config file does not exist
in the global path, OpenSSL will just use default values so
this should be a fine.

Another benefit is that the openssl config is now overrideable with
`environment.etc` on NixOS.
---
 .../development/libraries/openssl/default.nix | 32 +++++++++++--------
 1 file changed, 18 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
index 465f24ec2630..d3fa5f5be472 100644
--- a/pkgs/development/libraries/openssl/default.nix
+++ b/pkgs/development/libraries/openssl/default.nix
@@ -28,6 +28,11 @@
 # files.
 
 let
+  # We will load config from `/etc` if custom `conf` is not provided.
+  # For static builds, we will move the custom config to `etc` output
+  # to minimize the size of output whose path will be hardcoded.
+  etcOutput = if static && conf != null then "etc" else "out";
+
   common =
     {
       version,
@@ -91,11 +96,11 @@ let
         ]
         ++ lib.optional withDocs "doc"
         # Separate output for the runtime dependencies of the static build.
-        # Specifically, move OPENSSLDIR into this output, as its path will be
+        # Specifically, move OPENSSLDIR into this output, as its path may be
         # compiled into 'libcrypto.a'. This makes it a runtime dependency of
         # any package that statically links openssl, so we want to keep that
         # output minimal.
-        ++ lib.optional static "etc";
+        ++ lib.optional (etcOutput == "etc") "etc";
       setOutputFlags = false;
       separateDebugInfo =
         !stdenv.hostPlatform.isDarwin && !(stdenv.hostPlatform.useLLVM or false) && stdenv.cc.isGNU;
@@ -164,15 +169,7 @@ let
         [
           "shared" # "shared" builds both shared and static libraries
           "--libdir=lib"
-          (
-            if !static then
-              "--openssldir=etc/ssl"
-            else
-              # Move OPENSSLDIR to the 'etc' output for static builds. Prepend '/.'
-              # to the path to make it appear absolute before variable expansion,
-              # else the 'prefix' would be prepended to it.
-              "--openssldir=/.$(etc)/etc/ssl"
-          )
+          "--openssldir=${lib.optionalString (conf != null) (placeholder etcOutput)}/etc/ssl"
         ]
         ++ lib.optionals withCryptodev [
           "-DHAVE_CRYPTODEV"
@@ -226,6 +223,13 @@ let
         "MANSUFFIX=ssl"
       ];
 
+      installFlags = [
+        # When we configure `/etc/ssl`, it is not writeable so we need to override
+        # the installation path with a package output. Config files will not be loaded
+        # from the package but can still be useful as a reference.
+        "OPENSSLDIR=${placeholder etcOutput}/etc/ssl"
+      ];
+
       enableParallelBuilding = true;
 
       postInstall =
@@ -242,9 +246,6 @@ let
               if [ -n "$(echo $out/lib/*.so $out/lib/*.dylib $out/lib/*.dll)" ]; then
                   rm "$out/lib/"*.a
               fi
-
-              # 'etc' is a separate output on static builds only.
-              etc=$out
             ''
         )
         + ''
@@ -268,6 +269,9 @@ let
           mkdir $dev
           mv $out/include $dev/
 
+          # 'etc' is a separate output on static builds with explicit config only.
+          etc=${placeholder etcOutput}
+
           # remove dependency on Perl at runtime
           rm -r $etc/etc/ssl/misc
 
