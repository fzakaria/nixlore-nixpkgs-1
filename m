From: "Hongbo" <hehongbo@mail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] collectd: show warning if the xencpu plugin is enabled without root
Date: Mon, 07 Oct 2024 18:29:28 +0000
Message-ID: <347148.patch.5cfdce821735@nixpkgs.nixlore.dev>
In-Reply-To: <347148@nixpkgs.nixlore.dev>
References: <347148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347148/commits/5cfdce821735db372627cd141ad062bbf0624df7
X-GitHub-Login: hehongbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Hongbo <hehongbo@mail.com>
---
 nixos/modules/services/monitoring/collectd.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/nixos/modules/services/monitoring/collectd.nix b/nixos/modules/services/monitoring/collectd.nix
index fc97d4f63e6c..5ead211dbd9a 100644
--- a/nixos/modules/services/monitoring/collectd.nix
+++ b/nixos/modules/services/monitoring/collectd.nix
@@ -111,6 +111,14 @@ in
   };
 
   config = lib.mkIf cfg.enable {
+    warnings = lib.optional ((cfg.plugins ? xencpu) || cfg.user == "root") ''
+      The xencpu plugin for collectd typically requires root privileges. You
+      have enabled the xencpu plugin but collectd is not configured to run as
+      root. If you're running in a Xen dom0 environment and want to collect
+      metrics of hardware CPU load, you may need
+      `services.collectd.user = "root"`;
+    '';
+
     # 1200 is after the default (1000) but before mkAfter (1500).
     services.collectd.extraConfig = lib.mkOrder 1200 ''
       ${baseDirLine}
