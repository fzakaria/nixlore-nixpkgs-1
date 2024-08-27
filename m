From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/53] nixos/services.hitch: fmt
Date: Tue, 27 Aug 2024 20:59:37 +0000
Message-ID: <337799.patch.c3f20b189dce@nixpkgs.nixlore.dev>
In-Reply-To: <337799@nixpkgs.nixlore.dev>
References: <337799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337799/commits/c3f20b189dce4ea6353a7e446991e9cb9b67eddd
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/web-servers/hitch/default.nix    | 25 +++++++++----------
 1 file changed, 12 insertions(+), 13 deletions(-)

diff --git a/nixos/modules/services/web-servers/hitch/default.nix b/nixos/modules/services/web-servers/hitch/default.nix
index d3091e9fa037..0f0f6d2bd8ae 100644
--- a/nixos/modules/services/web-servers/hitch/default.nix
+++ b/nixos/modules/services/web-servers/hitch/default.nix
@@ -7,19 +7,18 @@
 let
   cfg = config.services.hitch;
   ocspDir = lib.optionalString cfg.ocsp-stapling.enabled "/var/cache/hitch/ocsp";
-  hitchConfig =
-    pkgs.writeText "hitch.conf" (
-      lib.concatStringsSep "\n" [
-        ("backend = \"${cfg.backend}\"")
-        (lib.concatMapStrings (s: "frontend = \"${s}\"\n") cfg.frontend)
-        (lib.concatMapStrings (s: "pem-file = \"${s}\"\n") cfg.pem-files)
-        ("ciphers = \"${cfg.ciphers}\"")
-        ("ocsp-dir = \"${ocspDir}\"")
-        "user = \"${cfg.user}\""
-        "group = \"${cfg.group}\""
-        cfg.extraConfig
-      ]
-    );
+  hitchConfig = pkgs.writeText "hitch.conf" (
+    lib.concatStringsSep "\n" [
+      ("backend = \"${cfg.backend}\"")
+      (lib.concatMapStrings (s: "frontend = \"${s}\"\n") cfg.frontend)
+      (lib.concatMapStrings (s: "pem-file = \"${s}\"\n") cfg.pem-files)
+      ("ciphers = \"${cfg.ciphers}\"")
+      ("ocsp-dir = \"${ocspDir}\"")
+      "user = \"${cfg.user}\""
+      "group = \"${cfg.group}\""
+      cfg.extraConfig
+    ]
+  );
 in
 {
   options = {
