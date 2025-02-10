From: "Chris Dombroski" <cdombroski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/zwave-js-ui: Add chown to allowed syscalls
Date: Mon, 10 Feb 2025 21:34:44 +0000
Message-ID: <380999.patch.63157e34d892@nixpkgs.nixlore.dev>
In-Reply-To: <380999@nixpkgs.nixlore.dev>
References: <380999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380999/commits/63157e34d892955234c18461f4c1c14b64912482
X-GitHub-Login: cdombroski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes: #379850
---
 nixos/modules/services/home-automation/zwave-js-ui.nix | 1 +
 nixos/tests/zwave-js-ui.nix                            | 2 +-
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/home-automation/zwave-js-ui.nix b/nixos/modules/services/home-automation/zwave-js-ui.nix
index 631986510b4f..d33bcbaad2d5 100644
--- a/nixos/modules/services/home-automation/zwave-js-ui.nix
+++ b/nixos/modules/services/home-automation/zwave-js-ui.nix
@@ -111,6 +111,7 @@ in
         SystemCallFilter = [
           "@system-service @pkey"
           "~@privileged @resources"
+          "@chown"
         ];
         UMask = "0077";
       };
diff --git a/nixos/tests/zwave-js-ui.nix b/nixos/tests/zwave-js-ui.nix
index 3aa90d75bb2e..ea468cdd1a5d 100644
--- a/nixos/tests/zwave-js-ui.nix
+++ b/nixos/tests/zwave-js-ui.nix
@@ -25,7 +25,7 @@ import ./make-test-python.nix (
       machine.wait_for_unit("zwave-js-ui.service")
       machine.wait_for_open_port(9999)
       machine.wait_until_succeeds("journalctl --since -1m --unit zwave-js-ui --grep 'Listening on port 9999host :: protocol HTTP'")
-      machine.wait_for_file("/var/lib/zwave-js-ui/nodes.json")
+      machine.wait_for_file("/var/lib/zwave-js-ui/users.json")
     '';
   }
 )
