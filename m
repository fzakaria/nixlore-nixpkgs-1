From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/dnsproxy: support systemd credentials in flags
Date: Sun, 04 Aug 2024 15:33:19 +0000
Message-ID: <332268.patch.fb9b44b0c2da@nixpkgs.nixlore.dev>
In-Reply-To: <332268@nixpkgs.nixlore.dev>
References: <332268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332268/commits/fb9b44b0c2da03fa7647c555dc8cbe212f38e4db
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds a new `secretFlags` option that loads the files using systemd
credentials [1], allowing sensitive files to be loaded by the service,
since it uses DynamicUser.

Closes #331797

[1]: https://systemd.io/CREDENTIALS/
---
 .../modules/services/networking/dnsproxy.nix  | 25 ++++++++++++++++++-
 1 file changed, 24 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/dnsproxy.nix b/nixos/modules/services/networking/dnsproxy.nix
index 1d1666e0941e..6a984b1065f2 100644
--- a/nixos/modules/services/networking/dnsproxy.nix
+++ b/nixos/modules/services/networking/dnsproxy.nix
@@ -12,6 +12,7 @@ let
     lists
     literalExpression
     maintainers
+    mapAttrsToList
     mkEnableOption
     mkIf
     mkOption
@@ -24,7 +25,11 @@ let
   yaml = pkgs.formats.yaml { };
   configFile = yaml.generate "config.yaml" cfg.settings;
 
-  finalFlags = (lists.optional (cfg.settings != { }) "--config-path=${configFile}") ++ cfg.flags;
+  finalFlags = (lists.optional (cfg.settings != { }) "--config-path=${configFile}")
+    ++ cfg.flags
+    # Set flags pointing to files loaded by systemd credentials.
+    # Note: %d is equivalent to $CREDENTIALS_DIRECTORY
+    ++ (mapAttrsToList (name: _: "--${name}=%d/${name}") cfg.secretFlags);
 in
 {
 
@@ -73,6 +78,22 @@ in
       '';
     };
 
+    # Allows files to be securely passed in command-line flags through systemd credentials
+    secretFlags = mkOption {
+      type = types.attrsOf (types.either types.str types.path);
+      default = { };
+      example = { tls-key = "/path/to/cert.key"; };
+      description = ''
+        An attribute set corresponding to command-line flags and
+        their values. The values are expected to be file paths that will be
+        loaded by systemd credentials, allowing sensitive files to be passed
+        to the service (e.g., certificate keys).
+        For details on the available options, see <https://github.com/AdguardTeam/dnsproxy#usage>.
+        Keep in mind that options passed through command-line flags override
+        config options.
+      '';
+    };
+
   };
 
   config = mkIf cfg.enable {
@@ -89,6 +110,8 @@ in
         RestartSec = 10;
         DynamicUser = true;
 
+        LoadCredential = mapAttrsToList (name: path: "${name}:${path}") cfg.secretFlags;
+
         AmbientCapabilities = "CAP_NET_BIND_SERVICE";
         LockPersonality = true;
         MemoryDenyWriteExecute = true;
