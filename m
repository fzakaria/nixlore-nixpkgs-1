From: "Tomodachi94" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/clamav: add system-clamav.slice
Date: Sat, 24 Aug 2024 00:19:10 +0000
Message-ID: <336896.patch.695b1c874d6c@nixpkgs.nixlore.dev>
In-Reply-To: <336896@nixpkgs.nixlore.dev>
References: <336896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336896/commits/695b1c874d6ca6a0b9f8dca24ad04e2ec307c296
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tracking: https://github.com/NixOS/nixpkgs/issues/279915
---
 nixos/modules/services/security/clamav.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/nixos/modules/services/security/clamav.nix b/nixos/modules/services/security/clamav.nix
index a23c19f685d2..90b69df2d4a3 100644
--- a/nixos/modules/services/security/clamav.nix
+++ b/nixos/modules/services/security/clamav.nix
@@ -164,6 +164,10 @@ in
     environment.etc."clamav/freshclam.conf".source = freshclamConfigFile;
     environment.etc."clamav/clamd.conf".source = clamdConfigFile;
 
+    systemd.slices.system-clamav = {
+      description = "ClamAV slice";
+    };
+
     systemd.services.clamav-daemon = mkIf cfg.daemon.enable {
       description = "ClamAV daemon (clamd)";
       after = optionals cfg.updater.enable [ "clamav-freshclam.service" ];
@@ -181,6 +185,7 @@ in
         PrivateTmp = "yes";
         PrivateDevices = "yes";
         PrivateNetwork = "yes";
+        Slice = "system-clamav.slice";
       };
     };
 
@@ -208,6 +213,7 @@ in
         Group = clamavGroup;
         PrivateTmp = "yes";
         PrivateDevices = "yes";
+        Slice = "system-clamav.slice";
       };
     };
 
@@ -229,6 +235,7 @@ in
         Group = clamavGroup;
         PrivateTmp = "yes";
         PrivateDevices = "yes";
+        Slice = "system-clamav.slice";
       };
     };
 
@@ -255,6 +262,7 @@ in
         Group = clamavGroup;
         PrivateTmp = "yes";
         PrivateDevices = "yes";
+        Slice = "system-clamav.slice";
       };
     };
 
@@ -275,6 +283,7 @@ in
       serviceConfig = {
         Type = "oneshot";
         ExecStart = "${cfg.package}/bin/clamdscan --multiscan --fdpass --infected --allmatch ${lib.concatStringsSep " " cfg.scanner.scanDirectories}";
+        Slice = "system-clamav.slice";
       };
     };
   };
