From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "prefetch-npm-deps: check response status and fail on error (#297863)"
Date: Mon, 16 Dec 2024 18:03:23 +0000
Message-ID: <365658.patch.59c5ef5569be@nixpkgs.nixlore.dev>
In-Reply-To: <365658@nixpkgs.nixlore.dev>
References: <365658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365658/commits/59c5ef5569be51fe5c95557fc18027f51ba37b0d
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 74e24a96dcd291d3ceedcf7bf67ef0e477a4376d.
---
 .../node/fetch-npm-deps/src/util.rs           | 32 +++++--------------
 1 file changed, 8 insertions(+), 24 deletions(-)

diff --git a/pkgs/build-support/node/fetch-npm-deps/src/util.rs b/pkgs/build-support/node/fetch-npm-deps/src/util.rs
index 36e2333a3e1a..023ba56793b9 100644
--- a/pkgs/build-support/node/fetch-npm-deps/src/util.rs
+++ b/pkgs/build-support/node/fetch-npm-deps/src/util.rs
@@ -1,4 +1,3 @@
-use anyhow::bail;
 use backoff::{retry, ExponentialBackoff};
 use data_encoding::BASE64;
 use digest::Digest;
@@ -6,7 +5,6 @@ use isahc::{
     config::{CaCertificate, Configurable, RedirectPolicy, SslOption},
     Body, Request, RequestExt,
 };
-use log::info;
 use nix_nar::{Encoder, NarError};
 use serde_json::{Map, Value};
 use sha2::Sha256;
@@ -17,7 +15,7 @@ use std::{
 };
 use url::Url;
 
-pub fn get_url(url: &Url) -> Result<Body, anyhow::Error> {
+pub fn get_url(url: &Url) -> Result<Body, isahc::Error> {
     let mut request = Request::get(url.as_str()).redirect_policy(RedirectPolicy::Limit(10));
 
     // Respect SSL_CERT_FILE if environment variable exists
@@ -39,27 +37,16 @@ pub fn get_url(url: &Url) -> Result<Body, anyhow::Error> {
         if let Ok(npm_tokens) = env::var("NIX_NPM_TOKENS") {
             if let Ok(tokens) = serde_json::from_str::<Map<String, Value>>(&npm_tokens) {
                 if let Some(token) = tokens.get(host).and_then(serde_json::Value::as_str) {
-                    info!("Found NPM token for {}. Adding authorization header to request.", host);
                     request = request.header("Authorization", format!("Bearer {token}"));
                 }
             }
         }
     }
 
-    let res = request.body(())?.send()?;
-    if !res.status().is_success() {
-        if res.status().is_client_error() {
-            bail!("Client error: {}", res.status());
-        }
-        if res.status().is_server_error() {
-            bail!("Server error: {}", res.status());
-        }
-        bail!("{}", res.status());
-    }
-    Ok(res.into_body())
+    Ok(request.body(())?.send()?.into_body())
 }
 
-pub fn get_url_body_with_retry(url: &Url) -> Result<Vec<u8>, anyhow::Error> {
+pub fn get_url_body_with_retry(url: &Url) -> Result<Vec<u8>, isahc::Error> {
     retry(ExponentialBackoff::default(), || {
         get_url(url)
             .and_then(|mut body| {
@@ -69,15 +56,12 @@ pub fn get_url_body_with_retry(url: &Url) -> Result<Vec<u8>, anyhow::Error> {
 
                 Ok(buf)
             })
-            .map_err(|err| match err.downcast_ref::<isahc::Error>() {
-                Some(isahc_err) => {
-                    if isahc_err.is_network() || isahc_err.is_timeout() {
-                        backoff::Error::transient(err)
-                    } else {
-                        backoff::Error::permanent(err)
-                    }
+            .map_err(|err| {
+                if err.is_network() || err.is_timeout() {
+                    backoff::Error::transient(err)
+                } else {
+                    backoff::Error::permanent(err)
                 }
-                None => backoff::Error::permanent(err),
             })
     })
     .map_err(|backoff_err| match backoff_err {
