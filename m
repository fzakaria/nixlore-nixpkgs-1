From: "Nathan Ringo" <nathan@remexre.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/systemd: make kbrequest target configurable
Date: Tue, 26 Mar 2024 21:35:56 +0000
Message-ID: <299310.patch.96595d60dadb@nixpkgs.nixlore.dev>
In-Reply-To: <299310@nixpkgs.nixlore.dev>
References: <299310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299310/commits/96595d60dadb9d036cfc8e4127d4b661544253e5
X-GitHub-Login: kescherCode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/systemd-lib.nix             | 2 +-
 nixos/modules/system/boot/systemd.nix | 8 ++++++++
 2 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/nixos/lib/systemd-lib.nix b/nixos/lib/systemd-lib.nix
index c00b2d0f207c..5dc8465f8805 100644
--- a/nixos/lib/systemd-lib.nix
+++ b/nixos/lib/systemd-lib.nix
@@ -279,7 +279,7 @@ in rec {
         # Stupid misc. symlinks.
         ln -s ${cfg.defaultUnit} $out/default.target
         ln -s ${cfg.ctrlAltDelUnit} $out/ctrl-alt-del.target
-        ln -s rescue.target $out/kbrequest.target
+        ln -s ${cfg.kbrequestUnit} $out/kbrequest.target
 
         mkdir -p $out/getty.target.wants/
         ln -s ../autovt@tty1.service $out/getty.target.wants/
diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index a8885aee78f2..ccd039f826df 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -293,6 +293,14 @@ in
       '';
     };
 
+    systemd.kbrequestUnit = mkOption {
+      type = types.str;
+      example = "rescue.target";
+      description = ''
+        Target that should be started when Alt+ArrowUp is pressed on the console.
+      '';
+    };
+
     globalEnvironment = mkOption {
       type = with types; attrsOf (nullOr (oneOf [ str path package ]));
       default = {};
