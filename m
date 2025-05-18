From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] trgui-ng: add 'updateScript'
Date: Sun, 18 May 2025 03:24:00 +0000
Message-ID: <408232.patch.094c27f02320@nixpkgs.nixlore.dev>
In-Reply-To: <408232@nixpkgs.nixlore.dev>
References: <408232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408232/commits/094c27f02320ee331a299f2d5334f4e1b979bf21
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trgui-ng/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/tr/trgui-ng/package.nix b/pkgs/by-name/tr/trgui-ng/package.nix
index 0d3c0f805fd5..8c36115b2c44 100644
--- a/pkgs/by-name/tr/trgui-ng/package.nix
+++ b/pkgs/by-name/tr/trgui-ng/package.nix
@@ -8,6 +8,7 @@
   dbip-country-lite,
   glib,
   libayatana-appindicator,
+  nix-update-script,
   openssl,
   pkg-config,
   rustPlatform,
@@ -93,6 +94,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildAndTestSubdir = "src-tauri";
 
   passthru = {
+    updateScript = nix-update-script {
+      extraArgs = [
+        "-s"
+        "frontend"
+      ];
+    };
     inherit frontend;
   };
 
