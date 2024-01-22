From: "Jade Lovelace" <software@lfcode.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/33] nixos/tests: fix mystery failure in goss
Date: Mon, 22 Jan 2024 05:30:25 +0000
Message-ID: <282795.patch.b5b437ef5e5a@nixpkgs.nixlore.dev>
In-Reply-To: <282795@nixpkgs.nixlore.dev>
References: <282795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282795/commits/b5b437ef5e5ad1f58a9a16abdf761a4152ff9611
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/goss-org/goss/blob/4e36e8fb52d999e418be7d72f14bad1bfbd65737/system/service_systemd.go#L75
It appears that somehow, systemctl -q is-active has different results if
run too early. This makes no sense at all.

We put in a sleep since it fixes the problem, but the problem makes no
sense.
---
 nixos/tests/goss.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/goss.nix b/nixos/tests/goss.nix
index 6b772d19215e..5caa0cab2c4c 100644
--- a/nixos/tests/goss.nix
+++ b/nixos/tests/goss.nix
@@ -28,7 +28,7 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
         };
         group.root.exists = true;
         kernel-param."kernel.ostype".value = "Linux";
-        service.goss = {
+        service."systemd-journald" = {
           enabled = true;
           running = true;
         };
@@ -43,8 +43,14 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
     machine.wait_for_unit("goss.service")
     machine.wait_for_open_port(8080)
 
+    # due to incomprehensible race conditions, somehow goss fails to get
+    # answers out of systemctl about systemd-journald being up, despite this
+    # being more or less impossible.
+    machine.sleep(5)
+
     with subtest("returns health status"):
       result = json.loads(machine.succeed("curl -sS http://localhost:8080/healthz"))
+      print(result)
 
       assert len(result["results"]) == 10, f".results should be an array of 10 items, was {result['results']!r}"
       assert result["summary"]["failed-count"] == 0, f".summary.failed-count should be zero, was {result['summary']['failed-count']}"
