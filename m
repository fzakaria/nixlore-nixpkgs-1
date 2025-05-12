From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/ntpd-rs: Validate the `ntpd-rs.toml` file
Date: Mon, 12 May 2025 02:53:54 +0000
Message-ID: <406331.patch.185eba314872@nixpkgs.nixlore.dev>
In-Reply-To: <406331@nixpkgs.nixlore.dev>
References: <406331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406331/commits/185eba3148723d34716e2773481c91d1cd1a25b1
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/ntp/ntpd-rs.nix | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/ntp/ntpd-rs.nix b/nixos/modules/services/networking/ntp/ntpd-rs.nix
index 14287ded9abf..f80ffa2d82cb 100644
--- a/nixos/modules/services/networking/ntp/ntpd-rs.nix
+++ b/nixos/modules/services/networking/ntp/ntpd-rs.nix
@@ -9,6 +9,17 @@ let
   cfg = config.services.ntpd-rs;
   format = pkgs.formats.toml { };
   configFile = format.generate "ntpd-rs.toml" cfg.settings;
+
+  validateConfig =
+    file:
+    pkgs.runCommand "validate-ntpd-rs.toml"
+      {
+        nativeBuildInputs = [ cfg.package ];
+      }
+      ''
+        ntp-ctl validate -c ${file}
+        ln -s "${file}" "$out"
+      '';
 in
 {
   options.services.ntpd-rs = {
@@ -77,7 +88,7 @@ in
         DynamicUser = true;
         ExecStart = [
           ""
-          "${lib.makeBinPath [ cfg.package ]}/ntp-daemon --config=${configFile}"
+          "${lib.makeBinPath [ cfg.package ]}/ntp-daemon --config=${validateConfig configFile}"
         ];
       };
     };
@@ -90,7 +101,7 @@ in
         DynamicUser = true;
         ExecStart = [
           ""
-          "${lib.makeBinPath [ cfg.package ]}/ntp-metrics-exporter --config=${configFile}"
+          "${lib.makeBinPath [ cfg.package ]}/ntp-metrics-exporter --config=${validateConfig configFile}"
         ];
       };
     };
