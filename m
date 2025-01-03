From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] licenses: add faircode parameter and checks to mkLicense
Date: Fri, 03 Jan 2025 18:06:18 +0000
Message-ID: <370685.patch.0c935628a30c@nixpkgs.nixlore.dev>
In-Reply-To: <370685@nixpkgs.nixlore.dev>
References: <370685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370685/commits/0c935628a30c0a57b05c8bc0bf2e6866ccea7baf
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 54 +++++++++++++++++++++++++++++++-----------------
 1 file changed, 35 insertions(+), 19 deletions(-)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 11b0314e9d70..1e81e5717571 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -2,25 +2,41 @@
 let
   inherit (lib) optionalAttrs;
 
-  mkLicense = lname: {
-    shortName ? lname,
-    # Most of our licenses are Free, explicitly declare unfree additions as such!
-    free ? true,
-    deprecated ? false,
-    spdxId ? null,
-    url ? null,
-    fullName ? null,
-    redistributable ? free
-  }@attrs: {
-    inherit shortName free deprecated redistributable;
-  } // optionalAttrs (attrs ? spdxId) {
-    inherit spdxId;
-    url = "https://spdx.org/licenses/${spdxId}.html";
-  } // optionalAttrs (attrs ? url) {
-    inherit url;
-  } // optionalAttrs (attrs ? fullName) {
-    inherit fullName;
-  };
+  mkLicense =
+    lname:
+    {
+      shortName ? lname,
+      # Most of our licenses are Free, explicitly declare unfree additions as such!
+      free ? true,
+      deprecated ? false,
+      spdxId ? null,
+      url ? null,
+      fullName ? null,
+      redistributable ? free,
+      faircode ? false,
+    }@attrs:
+    lib.throwIf (free && !redistributable) "License ${lname} is marked as free but not redistributable" (
+      lib.throwIf (free && faircode) "License ${lname} is marked as free but also Faircode" (
+        {
+          inherit
+            shortName
+            free
+            deprecated
+            redistributable
+            ;
+        }
+        // optionalAttrs (attrs ? spdxId) {
+          inherit spdxId;
+          url = "https://spdx.org/licenses/${spdxId}.html";
+        }
+        // optionalAttrs (attrs ? url) {
+          inherit url;
+        }
+        // optionalAttrs (attrs ? fullName) {
+          inherit fullName;
+        }
+      )
+    );
 
 in
 lib.mapAttrs mkLicense ({
