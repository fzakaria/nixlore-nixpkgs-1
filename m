From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] nixos/sudo-rs: uniformize ssh-agent auth behaviour with `security.sudo`
Date: Wed, 25 Oct 2023 23:55:07 +0000
Message-ID: <263471.patch.cd42b18a2c16@nixpkgs.nixlore.dev>
In-Reply-To: <263471@nixpkgs.nixlore.dev>
References: <263471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263471/commits/cd42b18a2c16f9bceaa282f693d24c6d5b30d7b8
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/sudo-rs.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/security/sudo-rs.nix b/nixos/modules/security/sudo-rs.nix
index 3f872e76df2c..2ef9cae8caf8 100644
--- a/nixos/modules/security/sudo-rs.nix
+++ b/nixos/modules/security/sudo-rs.nix
@@ -4,13 +4,10 @@ with lib;
 
 let
 
-  inherit (pkgs) sudo sudo-rs;
-
   cfg = config.security.sudo-rs;
 
-  enableSSHAgentAuth =
-    with config.security;
-    pam.enableSSHAgentAuth && pam.sudo.sshAgentAuth;
+  inherit (config.security.pam) enableSSHAgentAuth;
+  inherit (pkgs) sudo sudo-rs;
 
   usingMillersSudo = cfg.package.pname == sudo.pname;
   usingSudoRs = cfg.package.pname == sudo-rs.pname;
