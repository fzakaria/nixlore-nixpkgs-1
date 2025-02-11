From: "Arian van Putten" <arian.vanputten@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/tests/systemd-journal: test audit behaviour
Date: Tue, 11 Feb 2025 21:33:48 +0000
Message-ID: <381287.patch.9be1768420ff@nixpkgs.nixlore.dev>
In-Reply-To: <381287@nixpkgs.nixlore.dev>
References: <381287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381287/commits/9be1768420ffea6fe66dd9e428789aef3ac73323
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also tests the presence of an upstream bug

(cherry picked from commit bf3a70020c624e8f4aec631c4a22f58666b735e1)
---
 nixos/tests/systemd-journal.nix | 41 +++++++++++++++++++++++++++++++--
 1 file changed, 39 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/systemd-journal.nix b/nixos/tests/systemd-journal.nix
index a0c2f7ee19bb..63ae58970e84 100644
--- a/nixos/tests/systemd-journal.nix
+++ b/nixos/tests/systemd-journal.nix
@@ -7,12 +7,49 @@ import ./make-test-python.nix (
       maintainers = [ lewo ];
     };
 
-    nodes.machine = { };
+    nodes.machine = {
+      environment.systemPackages = [ pkgs.audit ];
+    };
+    nodes.auditd = {
+      security.auditd.enable = true;
+      environment.systemPackages = [ pkgs.audit ];
+    };
+    nodes.journaldAudit = {
+      services.journald.audit = true;
+      environment.systemPackages = [ pkgs.audit ];
+    };
 
     testScript = ''
       machine.wait_for_unit("multi-user.target")
-
       machine.succeed("journalctl --grep=systemd")
+
+      with subtest("no audit messages"):
+        machine.fail("journalctl _TRANSPORT=audit --grep 'unit=systemd-journald'")
+        machine.fail("journalctl _TRANSPORT=kernel --grep 'unit=systemd-journald'")
+
+      with subtest("auditd enabled"):
+        auditd.wait_for_unit("multi-user.target")
+
+        # logs should end up in the journald
+        auditd.succeed("journalctl _TRANSPORT=audit --grep 'unit=systemd-journald'")
+        # logs should end up in the auditd audit log
+        auditd.succeed("grep 'unit=systemd-journald' /var/log/audit/audit.log")
+        # logs should not end up in kmesg
+        machine.fail("journalctl _TRANSPORT=kernel --grep 'unit=systemd-journald'")
+
+
+      with subtest("journald audit"):
+        journaldAudit.wait_for_unit("multi-user.target")
+
+        # logs should end up in the journald
+        journaldAudit.succeed("journalctl _TRANSPORT=audit --grep 'unit=systemd-journald'")
+        # logs should NOT end up in audit log
+        journaldAudit.fail("grep 'unit=systemd-journald' /var/log/audit/audit.log")
+        # FIXME: If systemd fixes #15324 this test will start failing.
+        # You can fix this text by removing the below line.
+        # logs ideally should NOT end up in kmesg, but they do due to
+        # https://github.com/systemd/systemd/issues/15324
+        journaldAudit.succeed("journalctl _TRANSPORT=kernel --grep 'unit=systemd-journald'")
     '';
   }
 )
