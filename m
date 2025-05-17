From: "benaryorg" <binary@benary.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/systemd: no systemd-journald-audit on containers
Date: Sat, 17 May 2025 14:38:51 +0000
Message-ID: <407996.patch.e84e9d34bc6a@nixpkgs.nixlore.dev>
In-Reply-To: <407996@nixpkgs.nixlore.dev>
References: <407996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407996/commits/e84e9d34bc6a9edb82e36b05b917b90bac549192
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Containers do not have *systemd-journald-audit.socket* added to *additionalUpstreamSystemUnits*, something which is gated behind a condition based on *boot.isContainer*.
However the *wantedBy* was added without any additional check, therefore creating an empty unit with just the *WantedBy*.
This caused `systemd-analyze verify` to fail:

```text
systemd-journald-audit.socket: Unit has no Listen setting (ListenStream=, ListenDatagram=, ListenFIFO=, ...). Refusing.
systemd-journald-audit.socket: Cannot add dependency job, ignoring: Unit systemd-journald-audit.socket has a bad unit file setting.
systemd-journald-audit.socket: Cannot add dependency job, ignoring: Unit systemd-journald-audit.socket has a bad unit file setting.
```

For reference, this popped up in the context of #[360426](https://redirect.github.com/NixOS/nixpkgs/issues/360426).

Signed-off-by: benaryorg <binary@benary.org>
---
 nixos/modules/system/boot/systemd/journald.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/system/boot/systemd/journald.nix b/nixos/modules/system/boot/systemd/journald.nix
index c30630e04e4b..535b3944c70c 100644
--- a/nixos/modules/system/boot/systemd/journald.nix
+++ b/nixos/modules/system/boot/systemd/journald.nix
@@ -133,10 +133,12 @@ in
         "syslog.socket"
       ];
 
-    systemd.sockets.systemd-journald-audit.wantedBy = [
-      "systemd-journald.service"
-      "sockets.target"
-    ];
+    systemd.sockets.systemd-journald-audit = lib.mkIf (!config.boot.isContainer) {
+      wantedBy = [
+        "systemd-journald.service"
+        "sockets.target"
+      ];
+    };
 
     environment.etc = {
       "systemd/journald.conf".text = ''
