From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] wayscriber: install desktop entry
Date: Sat, 12 Dec 2026 17:28:34 +0000
Message-ID: <601434.patch.a634cf0c1741@nixpkgs.nixlore.dev>
In-Reply-To: <601434@nixpkgs.nixlore.dev>
References: <601434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601434/commits/a634cf0c1741893ac0820529a4e18b7c81801fb0
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Install the upstream desktop entry and the PNG icons in the standard hicolor sizes. The configurator is not built, thus its desktop entry is not installed.

Assisted-by: Claude:claude-fable-5-2
---
 pkgs/by-name/wa/wayscriber/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/wa/wayscriber/package.nix b/pkgs/by-name/wa/wayscriber/package.nix
index 2d80a59dfb81..bd388a51b885 100644
--- a/pkgs/by-name/wa/wayscriber/package.nix
+++ b/pkgs/by-name/wa/wayscriber/package.nix
@@ -24,6 +24,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
     libxkbcommon
   ];
   cargoHash = "sha256-QNzUjY3k8OLsOLzMuEKFy1xcAHVsUOQMipL0c3T7tsY=";
+
+  postInstall = ''
+    install -Dm644 packaging/wayscriber.desktop -t $out/share/applications
+    for size in 16 22 24 64 128; do
+      install -Dm644 packaging/icons/wayscriber-$size.png \
+        $out/share/icons/hicolor/''${size}x''${size}/apps/wayscriber.png
+    done
+  '';
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
