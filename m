From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] check-meta: add allowUnfreeLicensePredicate to accept specific unfree licenses
Date: Mon, 06 Jan 2025 18:54:17 +0000
Message-ID: <371522.patch.5e40949238e5@nixpkgs.nixlore.dev>
In-Reply-To: <371522@nixpkgs.nixlore.dev>
References: <371522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371522/commits/5e40949238e5cdcf521bddcebf191b92966aeb95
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
