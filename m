From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/test-instrumentation: forward journald to correct tty also in systemd initrd
Date: Fri, 18 Oct 2024 08:09:34 +0000
Message-ID: <349479.patch.ea9b0daeee2e@nixpkgs.nixlore.dev>
In-Reply-To: <349479@nixpkgs.nixlore.dev>
References: <349479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349479/commits/ea9b0daeee2e14fce2578bc00115ac9f513e3473
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a follow up for #339730 where forwarding was correctly setup for
stage 2 but not for stage 1 if it is using systemd.
---
 nixos/modules/testing/test-instrumentation.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/testing/test-instrumentation.nix b/nixos/modules/testing/test-instrumentation.nix
index 0f551dcbd63b..050c817e8718 100644
--- a/nixos/modules/testing/test-instrumentation.nix
+++ b/nixos/modules/testing/test-instrumentation.nix
@@ -90,6 +90,7 @@ in
         contents."/etc/systemd/journald.conf".text = ''
           [Journal]
           ForwardToConsole=yes
+          TTYPath=/dev/${qemu-common.qemuSerialDevice}
           MaxLevelConsole=debug
         '';
 
