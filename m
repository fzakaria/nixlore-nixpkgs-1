From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] check-meta: add allowUnfreeLicensePredicate to accept specific unfree licenses
Date: Fri, 03 Jan 2025 18:06:21 +0000
Message-ID: <370685.patch.e7e69668d95a@nixpkgs.nixlore.dev>
In-Reply-To: <370685@nixpkgs.nixlore.dev>
References: <370685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370685/commits/e7e69668d95ab151dedc3a8fce1e99fe74c25907
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/check-meta.nix | 19 ++++++++++++++++++-
 1 file changed, 18 insertions(+), 1 deletion(-)

diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index 502343f01fb3..c740484de240 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -115,13 +115,30 @@ let
   # }
   allowUnfreePredicate = config.allowUnfreePredicate or (x: false);
 
+  # Allow granular checks to allow only some unfree licenses
+  # Example:
+  # { ... }:
+  # {
+  #   allowUnfree = false;
+  #   allowUnfreeLicensePredicate = (license: licenses.faircode or false);
+  # }
+  allowUnfreeLicensePredicate = config.allowUnfreeLicensePredicate or (x: false);
+
   # Check whether unfree packages are allowed and if not, whether the
   # package has an unfree license and is not explicitly allowed by the
   # `allowUnfreePredicate` function.
   hasDeniedUnfreeLicense = attrs:
     hasUnfreeLicense attrs &&
     !allowUnfree &&
-    !allowUnfreePredicate attrs;
+    !allowUnfreePredicate attrs
+    && (
+      if isAttrs attrs.meta.license then
+        !allowUnfreeLicensePredicate attrs.meta.license
+      else if isString attrs.meta.license then
+        !allowUnfreeLicensePredicate { free = false; shortName = attrs.meta.license; }
+      else
+        any (license: !allowUnfreeLicensePredicate license) attrs.meta.license
+    );
 
   allowInsecureDefaultPredicate = x: builtins.elem (getNameWithVersion x) (config.permittedInsecurePackages or []);
   allowInsecurePredicate = x: (config.allowInsecurePredicate or allowInsecureDefaultPredicate) x;
