From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchNpmDeps: always enable TLS verification
Date: Mon, 21 Oct 2024 12:01:46 +0000
Message-ID: <350225.patch.51c5ca79e142@nixpkgs.nixlore.dev>
In-Reply-To: <350225@nixpkgs.nixlore.dev>
References: <350225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350225/commits/51c5ca79e1421d8cfb296242b6f6e73569a2b6df
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Credentials might still be present even if we are downloading in a FOD
so we should not disable the TLS verification.
Even without credentials being involved, attackers might still be able
to gather information that they would otherwise be unable to obtain.
---
 pkgs/build-support/node/fetch-npm-deps/default.nix | 8 +++++---
 pkgs/build-support/node/fetch-npm-deps/src/util.rs | 7 +------
 2 files changed, 6 insertions(+), 9 deletions(-)

diff --git a/pkgs/build-support/node/fetch-npm-deps/default.nix b/pkgs/build-support/node/fetch-npm-deps/default.nix
index a001f80b113c..60862bced16c 100644
--- a/pkgs/build-support/node/fetch-npm-deps/default.nix
+++ b/pkgs/build-support/node/fetch-npm-deps/default.nix
@@ -198,9 +198,11 @@
       # `{ "registry.example.com": "example-registry-bearer-token", ... }`
       impureEnvVars = lib.fetchers.proxyImpureEnvVars ++ [ "NIX_NPM_TOKENS" ];
 
-      SSL_CERT_FILE = if (hash_.outputHash == "" || hash_.outputHash == lib.fakeSha256 || hash_.outputHash == lib.fakeSha512 || hash_.outputHash == lib.fakeHash)
-        then "${cacert}/etc/ssl/certs/ca-bundle.crt"
-        else "/no-cert-file.crt";
+      SSL_CERT_FILE = let
+        nixSSLCertFile = builtins.getEnv "NIX_SSL_CERT_FILE";
+      in if nixSSLCertFile != ""
+      then nixSSLCertFile
+      else "${cacert}/etc/ssl/certs/ca-bundle.crt";
 
       outputHashMode = "recursive";
     } // hash_ // forceGitDeps_ // forceEmptyCache_);
diff --git a/pkgs/build-support/node/fetch-npm-deps/src/util.rs b/pkgs/build-support/node/fetch-npm-deps/src/util.rs
index 023ba56793b9..9059636fbefe 100644
--- a/pkgs/build-support/node/fetch-npm-deps/src/util.rs
+++ b/pkgs/build-support/node/fetch-npm-deps/src/util.rs
@@ -2,7 +2,7 @@ use backoff::{retry, ExponentialBackoff};
 use data_encoding::BASE64;
 use digest::Digest;
 use isahc::{
-    config::{CaCertificate, Configurable, RedirectPolicy, SslOption},
+    config::{CaCertificate, Configurable, RedirectPolicy},
     Body, Request, RequestExt,
 };
 use nix_nar::{Encoder, NarError};
@@ -23,11 +23,6 @@ pub fn get_url(url: &Url) -> Result<Body, isahc::Error> {
         if Path::new(&ssl_cert_file).exists() {
             // When file exists, use it. NIX_SSL_CERT_FILE will still override.
             request = request.ssl_ca_certificate(CaCertificate::file(ssl_cert_file));
-        } else if env::var("outputHash").is_ok() {
-            // When file does not exist, assume we are downloading in a FOD and
-            // therefore do not need to check certificates, since the output is
-            // already hashed.
-            request = request.ssl_options(SslOption::DANGER_ACCEPT_INVALID_CERTS);
         }
     }
 
