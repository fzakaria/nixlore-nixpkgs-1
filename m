From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.scrutiny: remove explicit wait for influxdb2
Date: Wed, 02 Oct 2024 18:41:09 +0000
Message-ID: <345994.patch.7b3e488b3d7e@nixpkgs.nixlore.dev>
In-Reply-To: <345994@nixpkgs.nixlore.dev>
References: <345994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345994/commits/7b3e488b3d7e9587afc5baca92c02bf21e18999c
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Explicitly waiting for influxdb2 in the test, instead of fixing the
underlying issue[1], was hiding a real bug[2]. Now that the bug has been
fixed we can remove the wait code.

[1] Commit 732d36522f4426e3f7e839e2694d28bbaead3f72 ("nixos/influxdb2: wait until service is ready")
[2] https://github.com/NixOS/nixpkgs/issues/317017 ("Scrutiny tries to start before influxdb has started")
---
 nixos/tests/scrutiny.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/nixos/tests/scrutiny.nix b/nixos/tests/scrutiny.nix
index 33160a6b3088..4ac1b47952e0 100644
--- a/nixos/tests/scrutiny.nix
+++ b/nixos/tests/scrutiny.nix
@@ -49,10 +49,6 @@ import ./make-test-python.nix ({ lib, ... }:
   testScript = ''
     start_all()
 
-    # Wait for InfluxDB to be available
-    machine.wait_for_unit("influxdb2")
-    machine.wait_for_open_port(8086)
-
     # Wait for Scrutiny to be available
     machine.wait_for_unit("scrutiny")
     machine.wait_for_open_port(8080)
