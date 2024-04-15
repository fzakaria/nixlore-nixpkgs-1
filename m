From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] nixos/systemd-resolved: Should be wanted by sysinit.target
Date: Mon, 15 Apr 2024 16:50:57 +0000
Message-ID: <304322.patch.154459858f66@nixpkgs.nixlore.dev>
In-Reply-To: <304322@nixpkgs.nixlore.dev>
References: <304322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304322/commits/154459858f661487e543ce5d1a2a3d37b9638da6
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As per its [Install] section upstream
---
 nixos/modules/system/boot/resolved.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/resolved.nix b/nixos/modules/system/boot/resolved.nix
index 6006ed7894c9..2c9a7ddee4f6 100644
--- a/nixos/modules/system/boot/resolved.nix
+++ b/nixos/modules/system/boot/resolved.nix
@@ -149,7 +149,7 @@ in
       ];
 
       systemd.services.systemd-resolved = {
-        wantedBy = [ "multi-user.target" ];
+        wantedBy = [ "sysinit.target" ];
         aliases = [ "dbus-org.freedesktop.resolve1.service" ];
         restartTriggers = [ config.environment.etc."systemd/resolved.conf".source ];
       };
