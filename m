From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tests/acme: drop unused variables
Date: Wed, 07 Feb 2024 14:00:28 +0000
Message-ID: <286999.patch.f97594c700c6@nixpkgs.nixlore.dev>
In-Reply-To: <286999@nixpkgs.nixlore.dev>
References: <286999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286999/commits/f97594c700c61543725871ee488b164946e186f7
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/acme.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/tests/acme.nix b/nixos/tests/acme.nix
index a857b098bdad..ddb3a4fc4256 100644
--- a/nixos/tests/acme.nix
+++ b/nixos/tests/acme.nix
@@ -382,8 +382,6 @@ in {
   testScript = { nodes, ... }:
     let
       caDomain = nodes.acme.test-support.acme.caDomain;
-      newServerSystem = nodes.webserver.config.system.build.toplevel;
-      switchToNewServer = "${newServerSystem}/bin/switch-to-configuration test";
     in
     # Note, wait_for_unit does not work for oneshot services that do not have RemainAfterExit=true,
     # this is because a oneshot goes from inactive => activating => inactive, and never
