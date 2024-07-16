From: "Wroclaw" <wroclaw223@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/15] lib/version-info-fixup: create
Date: Tue, 16 Jul 2024 20:50:16 +0000
Message-ID: <327740.patch.74a1ff8f036a@nixpkgs.nixlore.dev>
In-Reply-To: <327740@nixpkgs.nixlore.dev>
References: <327740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327740/commits/74a1ff8f036aa823cddc0571f4a2a6e22f4202f2
X-GitHub-Login: amozeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there must be a way to fix versionSuffix for non-flake environments
---
 lib/version-info-fixup.nix | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 lib/version-info-fixup.nix

diff --git a/lib/version-info-fixup.nix b/lib/version-info-fixup.nix
new file mode 100644
index 000000000000..367a6e2b968b
--- /dev/null
+++ b/lib/version-info-fixup.nix
@@ -0,0 +1,29 @@
+# This function produces a lib overlay to be used by the nixpkgs
+# & nixpkgs/lib to provide meaningful values for
+# `lib.trivial.version` et al..
+#
+# Internal and subject to change, don't use this anywhere else!
+
+# from caller
+{
+  # finalLib -> string
+  # or string
+  versionSuffix,
+  # default -> string
+  # or string
+  revision ? null,
+}:
+
+finalLib: prevLib: # lib overlay
+
+{
+  trivial = prevLib.trivial // {
+    versionSuffix =
+      if finalLib.isFunction versionSuffix then versionSuffix finalLib
+      else versionSuffix;
+    revisionWithDefault =
+      if finalLib.isFunction revision then revision
+      else if finalLib.isString revision then _: revision
+      else default: default;
+  };
+}
