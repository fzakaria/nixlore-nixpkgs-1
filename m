From: "Arian van Putten" <arian.vanputten@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] services/journald: re-enable systemd-journald-audit.socket
Date: Tue, 11 Feb 2025 21:33:46 +0000
Message-ID: <381287.patch.ed1f15c74711@nixpkgs.nixlore.dev>
In-Reply-To: <381287@nixpkgs.nixlore.dev>
References: <381287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381287/commits/ed1f15c747111e55aaca15d9ec6ef39bfbce8b7e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was broken due to https://github.com/systemd/systemd/pull/25687
but we never noticed.

(cherry picked from commit 13b10627307dcd9f5fee0a54a9d571132f1effa1)
---
 nixos/modules/system/boot/systemd/journald.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/system/boot/systemd/journald.nix b/nixos/modules/system/boot/systemd/journald.nix
index bfcacc4fa8eb..c72e2c5ed1c1 100644
--- a/nixos/modules/system/boot/systemd/journald.nix
+++ b/nixos/modules/system/boot/systemd/journald.nix
@@ -116,6 +116,8 @@ in
         "syslog.socket"
       ];
 
+    systemd.sockets.systemd-journald-audit.wantedBy = [ "systemd-journald.service" "sockets.target" ];
+
     environment.etc = {
       "systemd/journald.conf".text = ''
         [Journal]
