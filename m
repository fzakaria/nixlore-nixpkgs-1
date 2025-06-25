From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/tests/audit: test plugins
Date: Wed, 25 Jun 2025 21:30:30 +0000
Message-ID: <420043.patch.916d8b65cf2c@nixpkgs.nixlore.dev>
In-Reply-To: <420043@nixpkgs.nixlore.dev>
References: <420043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420043/commits/916d8b65cf2ca46089b03c6bb8eca45b87d3d287
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/audit.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/audit.nix b/nixos/tests/audit.nix
index b99a0f98f0ad..6f32a004e635 100644
--- a/nixos/tests/audit.nix
+++ b/nixos/tests/audit.nix
@@ -12,7 +12,13 @@
             "-a always,exit -F exe=${lib.getExe pkgs.hello} -k nixos-test"
           ];
         };
-        security.auditd.enable = true;
+        security.auditd = {
+          enable = true;
+          plugins.af_unix.active = true;
+          plugins.syslog.active = true;
+          # plugins.remote.active = true; # needs configuring a remote server for logging
+          # plugins.filter.active = true; # needs configuring allowlist/denylist
+        };
 
         environment.systemPackages = [ pkgs.hello ];
       };
@@ -25,6 +31,9 @@
     with subtest("Audit subsystem gets enabled"):
       assert "enabled 1" in machine.succeed("auditctl -s")
 
+    with subtest("unix socket plugin activated"):
+      machine.succeed("stat /var/run/audispd_events")
+
     with subtest("Custom rule produces audit traces"):
       machine.succeed("hello")
       print(machine.succeed("ausearch -k nixos-test -sc exit_group"))
