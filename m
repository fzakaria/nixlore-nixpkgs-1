From: "Jelle Besseling" <jelle@pingiun.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/vault-agent: make template value optional
Date: Wed, 24 Jan 2024 16:15:59 +0000
Message-ID: <283534.patch.e9ab2de5ed0d@nixpkgs.nixlore.dev>
In-Reply-To: <283534@nixpkgs.nixlore.dev>
References: <283534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283534/commits/e9ab2de5ed0d1ce725dbc8b6fe6161264f513416
X-GitHub-Login: pingiun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The template value in vault agent is not actually required to start the service. This is useful when only using vault agent for auto auth.
---
 nixos/modules/services/security/vault-agent.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/security/vault-agent.nix b/nixos/modules/services/security/vault-agent.nix
index f8c281442f5f..f578abe53672 100644
--- a/nixos/modules/services/security/vault-agent.nix
+++ b/nixos/modules/services/security/vault-agent.nix
@@ -46,8 +46,8 @@ let
               };
 
               template = mkOption {
-                default = [ ];
-                type = with types; listOf (attrsOf anything);
+                default = null;
+                type = with types; nullOr (listOf (attrsOf anything));
                 description =
                   let upstreamDocs =
                     if flavour == "vault-agent"
