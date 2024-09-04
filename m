From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] auditd: add a dependency on systemd-tmpfiles-setup
Date: Wed, 04 Sep 2024 08:02:31 +0000
Message-ID: <339465.patch.38d73e0c07d3@nixpkgs.nixlore.dev>
In-Reply-To: <339465@nixpkgs.nixlore.dev>
References: <339465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339465/commits/38d73e0c07d3460ea324b01610c4a350129fb56d
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is needed so that:
- users have been created (when using systemd-sysusers or userborn)
- /run and /var/run exist
---
 nixos/modules/security/auditd.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/security/auditd.nix b/nixos/modules/security/auditd.nix
index 30f0a049d8fd..e9ffecdfbea5 100644
--- a/nixos/modules/security/auditd.nix
+++ b/nixos/modules/security/auditd.nix
@@ -15,8 +15,15 @@
 
     systemd.services.auditd = {
       description = "Linux Audit daemon";
-      wantedBy = [ "basic.target" ];
-      before = [ "shutdown.target" ];
+      wantedBy = [ "sysinit.target" ];
+      after = [
+        "local-fs.target"
+        "systemd-tmpfiles-setup.service"
+      ];
+      before = [
+        "sysinit.target"
+        "shutdown.target"
+      ];
       conflicts = [ "shutdown.target" ];
 
       unitConfig = {
