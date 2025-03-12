From: =?utf-8?q?Jos=C3=A9_Ribeiro?= <work@jlbribeiro.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] zizmor: add passthru.updateScript
Date: Wed, 12 Mar 2025 15:49:43 +0000
Message-ID: <389266.patch.91d5d3573fb8@nixpkgs.nixlore.dev>
In-Reply-To: <389266@nixpkgs.nixlore.dev>
References: <389266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389266/commits/91d5d3573fb8b6e7ac2ab081e8e13cac797ef39c
X-GitHub-Login: jlbribeiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zi/zizmor/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/zi/zizmor/package.nix b/pkgs/by-name/zi/zizmor/package.nix
index 4994bb12c4ae..0f371b97f9d9 100644
--- a/pkgs/by-name/zi/zizmor/package.nix
+++ b/pkgs/by-name/zi/zizmor/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   fetchFromGitHub,
+  nix-update-script,
   rustPlatform,
   testers,
   zizmor,
@@ -24,6 +25,8 @@ rustPlatform.buildRustPackage rec {
     package = zizmor;
   };
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Tool for finding security issues in GitHub Actions setups";
     homepage = "https://woodruffw.github.io/zizmor/";
