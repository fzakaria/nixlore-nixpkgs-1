From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] av1an: filter updateScript
Date: Mon, 26 Aug 2024 02:33:19 +0000
Message-ID: <337381.patch.99e0d5c19b63@nixpkgs.nixlore.dev>
In-Reply-To: <337381@nixpkgs.nixlore.dev>
References: <337381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337381/commits/99e0d5c19b6370e741a1ce9084f41450030bdbd8
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream makes tags like `latest` that aren't stable releases
---
 pkgs/by-name/av/av1an-unwrapped/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/av/av1an-unwrapped/package.nix b/pkgs/by-name/av/av1an-unwrapped/package.nix
index 9090e954c002..7c5280af9fa9 100644
--- a/pkgs/by-name/av/av1an-unwrapped/package.nix
+++ b/pkgs/by-name/av/av1an-unwrapped/package.nix
@@ -41,7 +41,12 @@ rustPlatform.buildRustPackage rec {
   ];
 
   passthru = {
-    updateScript = nix-update-script { };
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version-regex"
+        "'^(\d*\.\d*\.\d*)$'"
+      ];
+    };
   };
 
   meta = {
