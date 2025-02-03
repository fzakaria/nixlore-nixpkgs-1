From: "Paavo Pokkinen" <paavo.pokkinen@cartman.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mirrord: add support for aarch64-darwin and x86_64-darwin
Date: Mon, 03 Feb 2025 07:44:25 +0000
Message-ID: <379042.patch.4dea13e848ce@nixpkgs.nixlore.dev>
In-Reply-To: <379042@nixpkgs.nixlore.dev>
References: <379042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379042/commits/4dea13e848ceacbc48d82cf8ddff746f0736ad24
X-GitHub-Login: paveq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mirrord/manifest.json | 8 ++++++++
 pkgs/by-name/mi/mirrord/update.py     | 2 ++
 2 files changed, 10 insertions(+)

diff --git a/pkgs/by-name/mi/mirrord/manifest.json b/pkgs/by-name/mi/mirrord/manifest.json
index ad8c3a098eeb..ae7afac8f32b 100644
--- a/pkgs/by-name/mi/mirrord/manifest.json
+++ b/pkgs/by-name/mi/mirrord/manifest.json
@@ -8,6 +8,14 @@
     "aarch64-linux": {
       "url": "https://github.com/metalbear-co/mirrord/releases/download/3.131.2/mirrord_linux_aarch64",
       "hash": "sha256-2SC/6Q43AhUjx2i3kwCLHIMEnxp23qbUuFXYKZBLin8="
+    },
+    "aarch64-darwin": {
+      "url": "https://github.com/metalbear-co/mirrord/releases/download/3.131.2/mirrord_mac_universal",
+      "hash": "sha256-uR7k9bE0J6Ald2joM+d51IbEIKBsigD+D5hAUeR17hk="
+    },
+    "x86_64-darwin": {
+      "url": "https://github.com/metalbear-co/mirrord/releases/download/3.131.2/mirrord_mac_universal",
+      "hash": "sha256-uR7k9bE0J6Ald2joM+d51IbEIKBsigD+D5hAUeR17hk="
     }
   }
 }
diff --git a/pkgs/by-name/mi/mirrord/update.py b/pkgs/by-name/mi/mirrord/update.py
index 6096b991b81a..5756363cfc7c 100755
--- a/pkgs/by-name/mi/mirrord/update.py
+++ b/pkgs/by-name/mi/mirrord/update.py
@@ -11,6 +11,8 @@ import httpx
 platforms = {
     "x86_64-linux": "linux_x86_64",
     "aarch64-linux": "linux_aarch64",
+    "aarch64-darwin": "mac_universal",
+    "x86_64-darwin": "mac_universal",
 }
 
 if __name__ == "__main__":
