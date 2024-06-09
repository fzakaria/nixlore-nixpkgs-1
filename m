From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lldap: fix eval
Date: Sun, 09 Jun 2024 14:39:52 +0000
Message-ID: <318539.patch.a2991904328a@nixpkgs.nixlore.dev>
In-Reply-To: <318539@nixpkgs.nixlore.dev>
References: <318539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318539/commits/a2991904328af68cf5d31351a2515d415a9e2da6
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: bf13eca852ac ("rustc: disable wasm32 if some gcc options are set")
---
 pkgs/servers/ldap/lldap/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/ldap/lldap/default.nix b/pkgs/servers/ldap/lldap/default.nix
index 28f05322c77c..c512b32d57c8 100644
--- a/pkgs/servers/ldap/lldap/default.nix
+++ b/pkgs/servers/ldap/lldap/default.nix
@@ -5,6 +5,7 @@
 , nixosTests
 , rustPlatform
 , rustc
+, stdenv
 , wasm-bindgen-cli
 , wasm-pack
 , which
