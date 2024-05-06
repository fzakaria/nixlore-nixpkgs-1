From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/fish: disable logrotate service in module test
Date: Mon, 06 May 2024 11:20:55 +0000
Message-ID: <309534.patch.f959fd3fff60@nixpkgs.nixlore.dev>
In-Reply-To: <309534@nixpkgs.nixlore.dev>
References: <309534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309534/commits/f959fd3fff605950d39fc0e71d6f3bcc303f11b3
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

headstart on https://github.com/NixOS/nixpkgs/pull/267880
---
 nixos/tests/fish.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/tests/fish.nix b/nixos/tests/fish.nix
index 3d9b13c6af70..c9a1bef51478 100644
--- a/nixos/tests/fish.nix
+++ b/nixos/tests/fish.nix
@@ -10,6 +10,8 @@ import ./make-test-python.nix ({ pkgs, ... }: {
         coreutils
         procps # kill collides with coreutils' to test https://github.com/NixOS/nixpkgs/issues/56432
       ];
+      # TODO: remove if/when #267880 is merged and this is a default
+      services.logrotate.enable = false;
     };
 
   testScript =
