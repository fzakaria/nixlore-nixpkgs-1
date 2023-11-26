From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] nixos/sudo-rs: uniformize ssh-agent auth behaviour with `security.sudo`
Date: Sun, 26 Nov 2023 18:58:07 +0000
Message-ID: <270228.patch.6c19b0636125@nixpkgs.nixlore.dev>
In-Reply-To: <270228@nixpkgs.nixlore.dev>
References: <270228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270228/commits/6c19b0636125e67ddf61942107adfa766ebc34d7
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cd42b18a2c16f9bceaa282f693d24c6d5b30d7b8)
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
