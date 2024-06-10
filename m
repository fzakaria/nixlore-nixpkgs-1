From: "DrakeTDL" <everyone@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] stash: add version.json
Date: Mon, 10 Jun 2024 20:58:03 +0000
Message-ID: <318908.patch.76ef4b4300f0@nixpkgs.nixlore.dev>
In-Reply-To: <318908@nixpkgs.nixlore.dev>
References: <318908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318908/commits/76ef4b4300f0926e0eba890fd952ed69927aaaef
X-GitHub-Login: DrakeTDL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stash/package.nix  | 23 +++++------------------
 pkgs/by-name/st/stash/version.json | 18 ++++++++++++++++++
 2 files changed, 23 insertions(+), 18 deletions(-)
 create mode 100644 pkgs/by-name/st/stash/version.json

diff --git a/pkgs/by-name/st/stash/package.nix b/pkgs/by-name/st/stash/package.nix
index 9fe8799df249..da44e64e95c5 100644
--- a/pkgs/by-name/st/stash/package.nix
+++ b/pkgs/by-name/st/stash/package.nix
@@ -4,30 +4,17 @@
   fetchurl,
 }:
 let
-
-  version = "0.26.1";
-
-  sources = {
-    x86_64-linux = {
-      url = "https://github.com/stashapp/stash/releases/download/v${version}/stash-linux";
-      hash = "sha256-Z+Zd3WXMABa8MmpX4xGdHavre5nzYkg5Ok+0b8dM1N4=";
-    };
-    aarch64-linux = {
-      url = "https://github.com/stashapp/stash/releases/download/v${version}/stash-linux-arm64v8";
-      hash = "sha256-5e2r/qZXD0nCuw+jPDb9LWGclFWpxHIrJsoLjbBvogg=";
-    };
-    x86_64-darwin = {
-      url = "https://github.com/stashapp/stash/releases/download/v${version}/stash-macos";
-      hash = "sha256-jJPsjVLneqmtZduiUjM1nPX7t39cH/UWTXve68EC4Jw=";
-    };
-  };
+  inherit (lib.importJSON ./version.json) url version sources;
 in
 stdenv.mkDerivation (finalAttrs: {
   inherit version;
 
   pname = "stash";
 
-  src = fetchurl { inherit (sources.${stdenv.system}) url hash; };
+  src = fetchurl {
+    inherit (sources.${stdenv.system}) hash;
+    url = "${url}/releases/download/${version}/${sources.${stdenv.system}.name}";
+  };
 
   dontUnpack = true;
 
diff --git a/pkgs/by-name/st/stash/version.json b/pkgs/by-name/st/stash/version.json
new file mode 100644
index 000000000000..274e146b44ca
--- /dev/null
+++ b/pkgs/by-name/st/stash/version.json
@@ -0,0 +1,18 @@
+{
+  "version": "v0.26.1",
+  "url": "https://github.com/stashapp/stash",
+  "sources": {
+    "x86_64-linux": {
+      "name": "stash-linux",
+      "hash": "sha256-Z+Zd3WXMABa8MmpX4xGdHavre5nzYkg5Ok+0b8dM1N4="
+    },
+    "aarch64-linux": {
+      "name": "stash-linux-arm64v8",
+      "hash": "sha256-5e2r/qZXD0nCuw+jPDb9LWGclFWpxHIrJsoLjbBvogg="
+    },
+    "x86_64-darwin": {
+      "name": "stash-macos",
+      "hash": "sha256-jJPsjVLneqmtZduiUjM1nPX7t39cH/UWTXve68EC4Jw="
+    }
+  }
+}
