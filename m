From: "Bruce Toll" <4109762+tollb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/tests/systemd-journal: Check container for systemd-journald-audit
Date: Tue, 25 Feb 2025 01:42:42 +0000
Message-ID: <384924.patch.7ae6bd38bdf7@nixpkgs.nixlore.dev>
In-Reply-To: <384924@nixpkgs.nixlore.dev>
References: <384924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384924/commits/7ae6bd38bdf789530a6e40cab1332ecea2b66867
X-GitHub-Login: tollb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Containers should not have a systemd-journal-audit.socket, as there is
no audit support in containers.
---
 nixos/tests/systemd-journal.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/nixos/tests/systemd-journal.nix b/nixos/tests/systemd-journal.nix
index 8b7cca0d7e2e..17edaf00f638 100644
--- a/nixos/tests/systemd-journal.nix
+++ b/nixos/tests/systemd-journal.nix
@@ -24,6 +24,12 @@ import ./make-test-python.nix (
       boot.kernel.sysctl."kernel.printk_ratelimit" = 0;
       boot.kernelParams = [ "audit_backlog_limit=8192" ];
     };
+    nodes.containerCheck = {
+      containers.c1 = {
+        autoStart = true;
+        config = { };
+      };
+    };
 
     testScript = ''
       machine.wait_for_unit("multi-user.target")
@@ -56,6 +62,16 @@ import ./make-test-python.nix (
         # logs ideally should NOT end up in kmesg, but they do due to
         # https://github.com/systemd/systemd/issues/15324
         journaldAudit.succeed("journalctl _TRANSPORT=kernel --grep 'unit=systemd-journald'")
+
+      with subtest("container systemd-journald-audit disabled"):
+        containerCheck.wait_for_unit("multi-user.target");
+        containerCheck.wait_until_succeeds("systemctl -M c1 is-active default.target");
+
+        # systemd-journald-audit.socket should not exist, so we expect exit status 4: "no such unit"
+        (status, output) = containerCheck.execute("systemctl -M c1 status systemd-journald-audit.socket")
+        containerCheck.log(output)
+        assert status == 4, f"systemd-journald-audit.socket should not exist in a container so we expect an exit status of 4, but status was: {status}"
+
     '';
   }
 )
