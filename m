From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] direwolf-unstable: init at 1.7-unstable-2025-04-29
Date: Sun, 11 May 2025 08:05:14 +0000
Message-ID: <406106.patch.25e32a44f52e@nixpkgs.nixlore.dev>
In-Reply-To: <406106@nixpkgs.nixlore.dev>
References: <406106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406106/commits/25e32a44f52eabce8e005cba315d4cb52e96a069
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/direwolf-unstable/package.nix | 41 +++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/di/direwolf-unstable/package.nix

diff --git a/pkgs/by-name/di/direwolf-unstable/package.nix b/pkgs/by-name/di/direwolf-unstable/package.nix
new file mode 100644
index 000000000000..7a9352f7ffb4
--- /dev/null
+++ b/pkgs/by-name/di/direwolf-unstable/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  fetchFromGitHub,
+  direwolf,
+  nix-update-script,
+  hamlibSupport ? true,
+  gpsdSupport ? true,
+  extraScripts ? false,
+}:
+
+(direwolf.override {
+  inherit hamlibSupport gpsdSupport extraScripts;
+}).overrideAttrs
+  (oldAttrs: {
+    version = "1.7-unstable-2025-04-29";
+
+    src = fetchFromGitHub {
+      owner = "wb2osz";
+      repo = "direwolf";
+      rev = "486b3cf1f685502af7dc87b0f9c9cead6800d47b";
+      hash = "sha256-VFBkOWHGZP7GjekHL3GY3BGkVXQbtyD1YPmu0xaQ1ME=";
+    };
+
+    postPatch =
+      builtins.replaceStrings
+        [
+          "decode_aprs.c"
+          "tocalls.txt"
+          "--replace-fail /etc/udev/rules.d/"
+        ]
+        [
+          "deviceid.c"
+          "tocalls.yaml"
+          "--replace-fail /usr/lib/udev/rules.d/ $out/lib/udev/rules.d/ --replace-fail /etc/udev/rules.d/"
+        ]
+        oldAttrs.postPatch;
+
+    dontVersionCheck = true;
+
+    passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch=dev" ]; };
+  })
