From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] stirling-pdf: add updateScript
Date: Mon, 19 Aug 2024 18:08:25 +0000
Message-ID: <335873.patch.290b0fa1f624@nixpkgs.nixlore.dev>
In-Reply-To: <335873@nixpkgs.nixlore.dev>
References: <335873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335873/commits/290b0fa1f624db6965b0f20d9db3cb2b57ebbaa5
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stirling-pdf/package.nix | 2 ++
 pkgs/by-name/st/stirling-pdf/update.sh   | 6 ++++++
 2 files changed, 8 insertions(+)
 create mode 100755 pkgs/by-name/st/stirling-pdf/update.sh

diff --git a/pkgs/by-name/st/stirling-pdf/package.nix b/pkgs/by-name/st/stirling-pdf/package.nix
index bd4360c86b73..5888ad860a75 100644
--- a/pkgs/by-name/st/stirling-pdf/package.nix
+++ b/pkgs/by-name/st/stirling-pdf/package.nix
@@ -58,6 +58,8 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  passthru.updateScript = ./update.sh;
+
   meta = {
     changelog = "https://github.com/Stirling-Tools/Stirling-PDF/releases/tag/v${finalAttrs.version}";
     description = "Locally hosted web application that allows you to perform various operations on PDF files";
diff --git a/pkgs/by-name/st/stirling-pdf/update.sh b/pkgs/by-name/st/stirling-pdf/update.sh
new file mode 100755
index 000000000000..ca9a479c6ef0
--- /dev/null
+++ b/pkgs/by-name/st/stirling-pdf/update.sh
@@ -0,0 +1,6 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p nix-update
+
+nix-update stirling-pdf
+$(nix-build -A stirling-pdf.mitmCache.updateScript)
+
