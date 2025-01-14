From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] emmet-language-server: remove unnecessary and non-deterministic files
Date: Tue, 14 Jan 2025 13:52:45 +0000
Message-ID: <373745.patch.18ca8a09e525@nixpkgs.nixlore.dev>
In-Reply-To: <373745@nixpkgs.nixlore.dev>
References: <373745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373745/commits/18ca8a09e525d912cc15da1ed3bd7bed1e31dc9e
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/em/emmet-language-server/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/em/emmet-language-server/package.nix b/pkgs/by-name/em/emmet-language-server/package.nix
index 72b8482c7ba8..2f75da2b24fc 100644
--- a/pkgs/by-name/em/emmet-language-server/package.nix
+++ b/pkgs/by-name/em/emmet-language-server/package.nix
@@ -36,6 +36,16 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook postBuild
   '';
 
+  # remove unnecessary and non-deterministic files
+  preInstall = ''
+    pnpm --ignore-scripts --prod prune
+    find -type f \( -name "*.ts" -o -name "*.map" \) -exec rm -rf {} +
+    # https://github.com/pnpm/pnpm/issues/3645
+    find node_modules -xtype l -delete
+
+    rm node_modules/.modules.yaml
+  '';
+
   installPhase = ''
     runHook preInstall
 
