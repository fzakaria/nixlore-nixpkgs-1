From: "StarkZarn" <67663172+StarkZarn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ipa: Add default and fallback shell
Date: Fri, 15 Nov 2024 20:10:26 +0000
Message-ID: <356269.patch.0bab27fd991b@nixpkgs.nixlore.dev>
In-Reply-To: <356269@nixpkgs.nixlore.dev>
References: <356269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356269/commits/0bab27fd991b591840de20b97c0f5850b5863620
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows users to login that have the loginShell set in LDAP. Without this, no user can successfully get a login shell on NixOS.

Co-authored-by: Artturin <Artturin@artturin.com>
---
 nixos/modules/security/ipa.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/security/ipa.nix b/nixos/modules/security/ipa.nix
index e746ca75724a..c4813b4bec9d 100644
--- a/nixos/modules/security/ipa.nix
+++ b/nixos/modules/security/ipa.nix
@@ -249,6 +249,8 @@ in {
 
       [nss]
       homedir_substring = /home
+      default_shell = ${getExe pkgs.bash}
+      shell_fallback = ${getExe pkgs.bash}
 
       [pam]
       pam_pwd_expiration_warning = 3
