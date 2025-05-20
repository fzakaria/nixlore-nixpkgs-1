From: "Bruce Toll" <4109762+tollb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/tests/systemd-journal: Fix failing tests
Date: Tue, 20 May 2025 13:30:29 +0000
Message-ID: <409070.patch.0c6b3ff33745@nixpkgs.nixlore.dev>
In-Reply-To: <409070@nixpkgs.nixlore.dev>
References: <409070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409070/commits/0c6b3ff33745cd88870db99e1bef1f2513b415d0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix regression from https://github.com/NixOS/nixpkgs/pull/379629.
The systemd-journal test has been failing on hydra since 2025-02-10.
See, for instance: https://hydra.nixos.org/build/290855155.

This commit enables auditing, as expected by the tests. It also
addresses an issue where audit messages were getting dropped due to
rate limits.

(cherry picked from commit 22d51e08cf1fb1af0c01b1a40edc5a6b7330a91b)
---
 nixos/tests/systemd-journal.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/tests/systemd-journal.nix b/nixos/tests/systemd-journal.nix
index 63ae58970e84..8b7cca0d7e2e 100644
--- a/nixos/tests/systemd-journal.nix
+++ b/nixos/tests/systemd-journal.nix
@@ -12,11 +12,17 @@ import ./make-test-python.nix (
     };
     nodes.auditd = {
       security.auditd.enable = true;
+      security.audit.enable = true;
       environment.systemPackages = [ pkgs.audit ];
+      boot.kernel.sysctl."kernel.printk_ratelimit" = 0;
+      boot.kernelParams = [ "audit_backlog_limit=8192" ];
     };
     nodes.journaldAudit = {
       services.journald.audit = true;
+      security.audit.enable = true;
       environment.systemPackages = [ pkgs.audit ];
+      boot.kernel.sysctl."kernel.printk_ratelimit" = 0;
+      boot.kernelParams = [ "audit_backlog_limit=8192" ];
     };
 
     testScript = ''
