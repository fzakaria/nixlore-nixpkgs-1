From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] zinit: add nix-update-script
Date: Fri, 22 Nov 2024 19:26:02 +0000
Message-ID: <358234.patch.62e22cdfc722@nixpkgs.nixlore.dev>
In-Reply-To: <358234@nixpkgs.nixlore.dev>
References: <358234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358234/commits/62e22cdfc722bdc7ad050ff3f1b854079e3fc2b0
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zi/zinit/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/zi/zinit/package.nix b/pkgs/by-name/zi/zinit/package.nix
index 3e808e4efbe7..295419ac4126 100644
--- a/pkgs/by-name/zi/zinit/package.nix
+++ b/pkgs/by-name/zi/zinit/package.nix
@@ -3,6 +3,7 @@
   lib,
   fetchFromGitHub,
   installShellFiles,
+  nix-update-script,
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
@@ -52,6 +53,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   #TODO: output doc through zshelldoc
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = {
     homepage = "https://github.com/zdharma-continuum/zinit";
     description = "Flexible zsh plugin manager";
