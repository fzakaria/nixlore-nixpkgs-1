From: "Jeremy Kescher" <jeremy@kescher.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/system: Change kbrequestUnit to be nullable
Date: Tue, 26 Mar 2024 21:35:57 +0000
Message-ID: <299310.patch.83ef2519a9ec@nixpkgs.nixlore.dev>
In-Reply-To: <299310@nixpkgs.nixlore.dev>
References: <299310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299310/commits/83ef2519a9ec039e8869b09c5e6449007d38b81d
X-GitHub-Login: kescherCode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/systemd-lib.nix             | 4 +++-
 nixos/modules/system/boot/systemd.nix | 8 +++++---
 2 files changed, 8 insertions(+), 4 deletions(-)

diff --git a/nixos/lib/systemd-lib.nix b/nixos/lib/systemd-lib.nix
index 5dc8465f8805..f68a2d3169da 100644
--- a/nixos/lib/systemd-lib.nix
+++ b/nixos/lib/systemd-lib.nix
@@ -279,7 +279,9 @@ in rec {
         # Stupid misc. symlinks.
         ln -s ${cfg.defaultUnit} $out/default.target
         ln -s ${cfg.ctrlAltDelUnit} $out/ctrl-alt-del.target
-        ln -s ${cfg.kbrequestUnit} $out/kbrequest.target
+        ${optionalString (cfg.kbrequestUnit != null) ''
+          ln -s ${cfg.kbrequestUnit} $out/kbrequest.target
+        ''}
 
         mkdir -p $out/getty.target.wants/
         ln -s ../autovt@tty1.service $out/getty.target.wants/
diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index ccd039f826df..fd0604f8e85c 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -293,11 +293,13 @@ in
       '';
     };
 
-    systemd.kbrequestUnit = mkOption {
-      type = types.str;
+    kbrequestUnit = mkOption {
+      default = "rescue.target";
+      type = types.nullOr types.str;
       example = "rescue.target";
       description = ''
-        Target that should be started when Alt+ArrowUp is pressed on the console.
+        Target that should be started when Alt+ArrowUp is pressed on the console;
+        see {manpage}`systemd.special(7)`.
       '';
     };
 
