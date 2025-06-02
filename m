From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-cloud-sdk: 2nd fix for pyopenssl
Date: Mon, 02 Jun 2025 22:18:19 +0000
Message-ID: <413332.c2932708209@nixpkgs.nixlore.dev>
In-Reply-To: <413332@nixpkgs.nixlore.dev>
References: <413332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413332#issuecomment-2932708209
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried
```diff
diff --git a/pkgs/tools/admin/google-cloud-sdk/default.nix b/pkgs/tools/admin/google-cloud-sdk/default.nix
index d35b06b8c623..3448b4ccd80f 100644
--- a/pkgs/tools/admin/google-cloud-sdk/default.nix
+++ b/pkgs/tools/admin/google-cloud-sdk/default.nix
@@ -13,6 +13,7 @@
   fetchurl,
   makeWrapper,
   python3,
+  rustPlatform,
   openssl,
   jq,
   callPackage,
@@ -25,6 +26,25 @@ let
   pythonCustom = python3.override {
     self = pythonCustom;
     packageOverrides = _: super: {
+      cryptography = (super.cryptography.override {
+        cryptography-vectors = super.cryptography.vectors.overridePythonAttrs (old: {
+          src = old.src.override {
+            hash = "sha256-/2qIUmX0hOiQcndhS3Ppx3SwFlhiOtdj3eKFgYjkhrQ=";
+          };
+        });
+      }).overridePythonAttrs (old: rec {
+        version = "43.0.3";
+        src = old.src.override {
+          tag = version;
+          hash = "sha256-Tocm/yAA2REGpbH+8w5QA11E/yDQmgn7AuCY4pdTH9o=";
+        };
+        cargoDeps = rustPlatform.fetchCargoVendor {
+          pname = "cryptography";
+          inherit version src cargoRoot;
+          hash = "sha256-e6V8QJAiP1EJAJxU+KchJBIyz5wUTxxK5NtXqmlVHII=";
+        };
+        cargoRoot = "src/rust";
+      });
       pyopenssl = super.pyopenssl.overridePythonAttrs (old: rec {
         version = "24.2.1";
         src = old.src.override {
```
and got the same test failure.
