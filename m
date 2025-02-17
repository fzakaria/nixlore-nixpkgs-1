From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pizauth: add updateScript
Date: Mon, 17 Feb 2025 03:22:45 +0000
Message-ID: <382730.patch.1f952cc13667@nixpkgs.nixlore.dev>
In-Reply-To: <382730@nixpkgs.nixlore.dev>
References: <382730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382730/commits/1f952cc136671fb763a9b90b16aa46041ed691a5
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pizauth/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/pi/pizauth/package.nix b/pkgs/by-name/pi/pizauth/package.nix
index 488ee03beda3..43d6b697f892 100644
--- a/pkgs/by-name/pi/pizauth/package.nix
+++ b/pkgs/by-name/pi/pizauth/package.nix
@@ -3,6 +3,7 @@
   rustPlatform,
   fetchFromGitHub,
   installShellFiles,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -26,6 +27,8 @@ rustPlatform.buildRustPackage rec {
       --bash share/bash/completion.bash
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Command-line OAuth2 authentication daemon";
     homepage = "https://github.com/ltratt/pizauth";
