From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/tests/prometheus-exporters/knot: update for 3.4.0
Date: Mon, 02 Sep 2024 12:42:30 +0000
Message-ID: <338995.patch.fcc561f3902f@nixpkgs.nixlore.dev>
In-Reply-To: <338995@nixpkgs.nixlore.dev>
References: <338995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338995/commits/fcc561f3902f16563a40d4b66c2840336f79c814
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removes deprecated and now removed fields from the config.
---
 nixos/tests/prometheus-exporters.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/nixos/tests/prometheus-exporters.nix b/nixos/tests/prometheus-exporters.nix
index 6a4abab7cc12..3d12ff128e26 100644
--- a/nixos/tests/prometheus-exporters.nix
+++ b/nixos/tests/prometheus-exporters.nix
@@ -530,9 +530,6 @@ let
                 global-module: mod-stats
                 dnssec-signing: off
                 zonefile-sync: -1
-                journal-db: /var/lib/knot/journal
-                kasp-db: /var/lib/knot/kasp
-                timer-db: /var/lib/knot/timer
                 zonefile-load: difference
                 storage: ${pkgs.buildEnv {
                   name = "foo";
