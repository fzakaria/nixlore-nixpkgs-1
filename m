From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] watchexec: add passthru.updateScript
Date: Sun, 18 May 2025 12:26:35 +0000
Message-ID: <408366.patch.cbf54c37a34b@nixpkgs.nixlore.dev>
In-Reply-To: <408366@nixpkgs.nixlore.dev>
References: <408366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408366/commits/cbf54c37a34b302da2b3d3caad2a983a6ffb04b0
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/watchexec/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/wa/watchexec/package.nix b/pkgs/by-name/wa/watchexec/package.nix
index c6adc8d680dc..539390db5167 100644
--- a/pkgs/by-name/wa/watchexec/package.nix
+++ b/pkgs/by-name/wa/watchexec/package.nix
@@ -4,6 +4,7 @@
   rustPlatform,
   fetchFromGitHub,
   installShellFiles,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -41,6 +42,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --zsh completions/zsh
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Executes commands in response to file modifications";
     homepage = "https://watchexec.github.io/";
