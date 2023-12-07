From: "StarkZarn" <67663172+StarkZarn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] Add shell override for NixOS bash location
Date: Thu, 07 Dec 2023 15:59:27 +0000
Message-ID: <272711.patch.30afb728b4eb@nixpkgs.nixlore.dev>
In-Reply-To: <272711@nixpkgs.nixlore.dev>
References: <272711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272711/commits/30afb728b4eb560bbbd3ef1d69d974bebab43e50
X-GitHub-Login: StarkZarn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows users to login that have the loginShell set in LDAP. Without this, no user can successfully get a login shell on NixOS due to pathing
---
 nixos/modules/security/ipa.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/security/ipa.nix b/nixos/modules/security/ipa.nix
index 69a670cd5e4a..aab75f2c4118 100644
--- a/nixos/modules/security/ipa.nix
+++ b/nixos/modules/security/ipa.nix
@@ -230,6 +230,7 @@ in {
 
       [nss]
       homedir_substring = /home
+      override_shell = /run/current-system/sw/bin/bash
 
       [pam]
       pam_pwd_expiration_warning = 3
