From: "XYenon" <i@xyenon.bid>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pam_rssh: add update script
Date: Thu, 26 Jun 2025 07:33:59 +0000
Message-ID: <420141.patch.993f43c6a56a@nixpkgs.nixlore.dev>
In-Reply-To: <420141@nixpkgs.nixlore.dev>
References: <420141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420141/commits/993f43c6a56a5f148e00e28b04545c90fb192491
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pam_rssh/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/pa/pam_rssh/package.nix b/pkgs/by-name/pa/pam_rssh/package.nix
index cc95d3acc04a..980f386f94b4 100644
--- a/pkgs/by-name/pa/pam_rssh/package.nix
+++ b/pkgs/by-name/pa/pam_rssh/package.nix
@@ -7,6 +7,7 @@
   openssl,
   pam,
   openssh,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -66,6 +67,8 @@ rustPlatform.buildRustPackage rec {
     ssh-add $HOME/.ssh/id_rsa
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = with lib; {
     description = "PAM module for authenticating via ssh-agent, written in Rust";
     homepage = "https://github.com/z4yx/pam_rssh";
