From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/dnsproxy: rfc format style
Date: Sun, 04 Aug 2024 15:33:20 +0000
Message-ID: <332268.patch.70b8435abac9@nixpkgs.nixlore.dev>
In-Reply-To: <332268@nixpkgs.nixlore.dev>
References: <332268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332268/commits/70b8435abac90f22ffed3f7b023d7f925f0b7bac
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/dnsproxy.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/dnsproxy.nix b/nixos/modules/services/networking/dnsproxy.nix
index 6a984b1065f2..66ebbe033ca9 100644
--- a/nixos/modules/services/networking/dnsproxy.nix
+++ b/nixos/modules/services/networking/dnsproxy.nix
@@ -25,7 +25,8 @@ let
   yaml = pkgs.formats.yaml { };
   configFile = yaml.generate "config.yaml" cfg.settings;
 
-  finalFlags = (lists.optional (cfg.settings != { }) "--config-path=${configFile}")
+  finalFlags =
+    (lists.optional (cfg.settings != { }) "--config-path=${configFile}")
     ++ cfg.flags
     # Set flags pointing to files loaded by systemd credentials.
     # Note: %d is equivalent to $CREDENTIALS_DIRECTORY
@@ -82,7 +83,9 @@ in
     secretFlags = mkOption {
       type = types.attrsOf (types.either types.str types.path);
       default = { };
-      example = { tls-key = "/path/to/cert.key"; };
+      example = {
+        tls-key = "/path/to/cert.key";
+      };
       description = ''
         An attribute set corresponding to command-line flags and
         their values. The values are expected to be file paths that will be
