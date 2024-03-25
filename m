From: =?utf-8?q?Federico_Dami=C3=A1n_Schonborn?= <federicoschonborn@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/25] nixosTests.budgie: install all plugins
Date: Mon, 25 Mar 2024 03:48:30 +0000
Message-ID: <298832.patch.f8ab78e34986@nixpkgs.nixlore.dev>
In-Reply-To: <298832@nixpkgs.nixlore.dev>
References: <298832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298832/commits/f8ab78e34986a50c0ec38c454e21dc070e3efb48
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Federico Damián Schonborn <federicoschonborn@disroot.org>
---
 nixos/tests/budgie.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/nixos/tests/budgie.nix b/nixos/tests/budgie.nix
index 203e718c8c6d..cb27bc9eb952 100644
--- a/nixos/tests/budgie.nix
+++ b/nixos/tests/budgie.nix
@@ -24,9 +24,7 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
 
     services.xserver.desktopManager.budgie = {
       enable = true;
-      extraPlugins = [
-        pkgs.budgiePlugins.budgie-analogue-clock-applet
-      ];
+      extraPlugins = builtins.filter lib.isDerivation (builtins.attrValues pkgs.budgiePlugins);
     };
   };
 
