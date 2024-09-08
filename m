From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] nixos/tests/chrony: actually restart chrony when switching to hardened config
Date: Sun, 08 Sep 2024 05:30:16 +0000
Message-ID: <340445.patch.97a449ee8f51@nixpkgs.nixlore.dev>
In-Reply-To: <340445@nixpkgs.nixlore.dev>
References: <340445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340445/commits/97a449ee8f51295505141b7843dbf269d68cb2fe
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks the test. Fun.
---
 nixos/tests/chrony.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/chrony.nix b/nixos/tests/chrony.nix
index ff8bb271f237..2dcc363728be 100644
--- a/nixos/tests/chrony.nix
+++ b/nixos/tests/chrony.nix
@@ -23,7 +23,8 @@ import ./make-test-python.nix ({ lib, ... }:
     machine.start()
     machine.wait_for_unit('multi-user.target')
     machine.succeed('systemctl is-active chronyd.service')
-    machine.succeed('/run/current-system/specialisation/hardened/bin/switch-to-configuration test')
-    machine.succeed('systemctl is-active chronyd.service')
+    machine.succeed('/run/booted-system/specialisation/hardened/bin/switch-to-configuration test')
+    machine.succeed('systemctl restart chronyd.service')
+    machine.wait_for_unit('chronyd.service')
   '';
 })
