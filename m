From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/*: cleanup code-escaped manpage urls
Date: Wed, 05 Feb 2025 12:23:28 +0000
Message-ID: <379589.patch.18e12e5a8595@nixpkgs.nixlore.dev>
In-Reply-To: <379589@nixpkgs.nixlore.dev>
References: <379589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379589/commits/18e12e5a8595d51795f91c8c75299de8dfd4becf
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Done with

    rg '[a-zA-Z.-]+\([0-9]+\)' -tnix nixos/ -l | xe sd '`\{manpage\}`([a-zA-Z.-]+\([0-9]+\))``' '{manpage}`$1`'
---
 nixos/modules/config/swap.nix                | 4 ++--
 nixos/modules/services/hardware/thinkfan.nix | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/config/swap.nix b/nixos/modules/config/swap.nix
index e262d0fb1c7e..0e08a986e925 100644
--- a/nixos/modules/config/swap.nix
+++ b/nixos/modules/config/swap.nix
@@ -46,7 +46,7 @@ let
           If not specified, the amount of data to read from `source` will be
           determined by cryptsetup.
 
-          See `{manpage}`cryptsetup-open(8)`` for details.
+          See {manpage}`cryptsetup-open(8)` for details.
         '';
       };
 
@@ -60,7 +60,7 @@ let
           If not specified, the default sector size is determined from the
           underlying block device.
 
-          See `{manpage}`cryptsetup-open(8)`` for details.
+          See {manpage}`cryptsetup-open(8)` for details.
         '';
       };
 
diff --git a/nixos/modules/services/hardware/thinkfan.nix b/nixos/modules/services/hardware/thinkfan.nix
index 023c0be0e2c7..33f1ae422b2d 100644
--- a/nixos/modules/services/hardware/thinkfan.nix
+++ b/nixos/modules/services/hardware/thinkfan.nix
@@ -259,7 +259,7 @@ in
         description = ''
           Thinkfan settings. Use this option to configure thinkfan
           settings not exposed in a NixOS option or to bypass one.
-          Before changing this, read the `{manpage}`thinkfan.conf(5)``
+          Before changing this, read the {manpage}`thinkfan.conf(5)`
           manpage and take a look at the example config file at
           <https://github.com/vmatare/thinkfan/blob/master/examples/thinkfan.yaml>
         '';
