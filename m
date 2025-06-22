From: "znaniye" <zn4niye@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] renode-unstable: rename to renode-unstable-bin
Date: Sun, 22 Jun 2025 23:04:07 +0000
Message-ID: <419116.patch.68104f05895e@nixpkgs.nixlore.dev>
In-Reply-To: <419116@nixpkgs.nixlore.dev>
References: <419116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419116/commits/68104f05895ea7fdb199485884e16d31c9f82bb5
X-GitHub-Login: znaniye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../re/renode-unstable-bin/package.nix        | 38 +++++++++++++++++++
 pkgs/by-name/re/renode-unstable/package.nix   | 38 -------------------
 2 files changed, 38 insertions(+), 38 deletions(-)
 create mode 100644 pkgs/by-name/re/renode-unstable-bin/package.nix
 delete mode 100644 pkgs/by-name/re/renode-unstable/package.nix

diff --git a/pkgs/by-name/re/renode-unstable-bin/package.nix b/pkgs/by-name/re/renode-unstable-bin/package.nix
new file mode 100644
index 000000000000..ddfca5a5b4ce
--- /dev/null
+++ b/pkgs/by-name/re/renode-unstable-bin/package.nix
@@ -0,0 +1,38 @@
+{
+  fetchurl,
+  renode-bin,
+  writeScript,
+}:
+
+renode-bin.overrideAttrs (
+  finalAttrs: _: {
+    pname = "renode-unstable";
+    version = "1.16.0+20250805git769469683";
+
+    src = fetchurl {
+      url = "https://builds.renode.io/renode-${finalAttrs.version}.linux-dotnet.tar.gz";
+      hash = "sha256-UZSfdJ14igoqaFCwCZmy29MfKZcxr7j8RtI/epHs2WI=";
+    };
+
+    passthru.updateScript =
+      let
+        versionRegex = "[0-9\\.\\+]+[^\\+]*.";
+      in
+      writeScript "${finalAttrs.pname}-updater" ''
+        #!/usr/bin/env nix-shell
+        #!nix-shell -i bash -p common-updater-scripts curl gnugrep gnused pup
+
+        latestVersion=$(
+          curl -sS https://builds.renode.io \
+            | pup 'a text{}' \
+            | egrep 'renode-${versionRegex}\.linux-dotnet\.tar\.gz' \
+            | head -n1 \
+            | sed -e 's,renode-\(.*\)\.linux-dotnet\.tar\.gz,\1,g'
+        )
+
+        update-source-version ${finalAttrs.pname} "$latestVersion" \
+          --file=pkgs/by-name/re/${finalAttrs.pname}/package.nix \
+          --system=x86_64-linux
+      '';
+  }
+)
diff --git a/pkgs/by-name/re/renode-unstable/package.nix b/pkgs/by-name/re/renode-unstable/package.nix
deleted file mode 100644
index af344a2e1608..000000000000
--- a/pkgs/by-name/re/renode-unstable/package.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{
-  renode,
-  fetchurl,
-  writeScript,
-}:
-
-renode.overrideAttrs (
-  finalAttrs: _: {
-    pname = "renode-unstable";
-    version = "1.16.0+20250805git769469683";
-
-    src = fetchurl {
-      url = "https://builds.renode.io/renode-${finalAttrs.version}.linux-dotnet.tar.gz";
-      hash = "sha256-UZSfdJ14igoqaFCwCZmy29MfKZcxr7j8RtI/epHs2WI=";
-    };
-
-    passthru.updateScript =
-      let
-        versionRegex = "[0-9\\.\\+]+[^\\+]*.";
-      in
-      writeScript "${finalAttrs.pname}-updater" ''
-        #!/usr/bin/env nix-shell
-        #!nix-shell -i bash -p common-updater-scripts curl gnugrep gnused pup
-
-        latestVersion=$(
-          curl -sS https://builds.renode.io \
-            | pup 'a text{}' \
-            | egrep 'renode-${versionRegex}\.linux-dotnet\.tar\.gz' \
-            | head -n1 \
-            | sed -e 's,renode-\(.*\)\.linux-dotnet\.tar\.gz,\1,g'
-        )
-
-        update-source-version ${finalAttrs.pname} "$latestVersion" \
-          --file=pkgs/by-name/re/${finalAttrs.pname}/package.nix \
-          --system=x86_64-linux
-      '';
-  }
-)
