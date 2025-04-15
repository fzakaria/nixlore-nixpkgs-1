From: "Rob Glossop" <robgssp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] logind: reload on config change
Date: Tue, 15 Apr 2025 15:26:54 +0000
Message-ID: <398894.patch.4caa81fb3016@nixpkgs.nixlore.dev>
In-Reply-To: <398894@nixpkgs.nixlore.dev>
References: <398894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398894/commits/4caa81fb3016c990d778bb2c2e99f9c8be6cd574
X-GitHub-Login: robgssp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/systemd/logind.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/system/boot/systemd/logind.nix b/nixos/modules/system/boot/systemd/logind.nix
index 456d0d99b075..b154ffead3b2 100644
--- a/nixos/modules/system/boot/systemd/logind.nix
+++ b/nixos/modules/system/boot/systemd/logind.nix
@@ -212,6 +212,8 @@ in
     # - systemd announcement: https://github.com/systemd/systemd/blob/22043e4317ecd2bc7834b48a6d364de76bb26d91/NEWS#L103-L112
     # - this might be addressed in the future by xorg
     #systemd.services.systemd-logind.restartTriggers = [ config.environment.etc."systemd/logind.conf".source ];
+    systemd.services.systemd-logind.reloadTriggers = [ config.environment.etc."systemd/logind.conf".source ];
+
     systemd.services.systemd-logind.restartIfChanged = false;
     systemd.services.systemd-logind.stopIfChanged = false;
 
