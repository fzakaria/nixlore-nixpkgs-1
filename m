From: "Simon Hauser" <simon.hauser@helsinki-systems.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos/tests/mariadb-galera: fix test failing with new default IPv6 configuration
Date: Thu, 15 Aug 2024 14:47:49 +0000
Message-ID: <334878.patch.4e21dd5c28f5@nixpkgs.nixlore.dev>
In-Reply-To: <334878@nixpkgs.nixlore.dev>
References: <334878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334878/commits/4e21dd5c28f556af394bba9314f87afb4409bd24
X-GitHub-Login: Conni2461
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/mysql/mariadb-galera.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/mysql/mariadb-galera.nix b/nixos/tests/mysql/mariadb-galera.nix
index 44e515554409..65705afbf82c 100644
--- a/nixos/tests/mysql/mariadb-galera.nix
+++ b/nixos/tests/mysql/mariadb-galera.nix
@@ -53,6 +53,7 @@ let
                       prefixLength = 24;
                     }
                   ];
+                  ipv6.addresses = lib.mkForce [ ];
                 };
                 extraHosts = lib.concatMapStringsSep "\n" (i: "192.168.1.${toString i} galera_0${toString i}") (
                   lib.range 1 6
