From: "Albert Peschar" <albert@peschar.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/yggdrasil: handle /var/lib/yggdrasil on mountpoint
Date: Fri, 29 Dec 2023 12:36:09 +0000
Message-ID: <277529.patch.59ebc555579b@nixpkgs.nixlore.dev>
In-Reply-To: <277529@nixpkgs.nixlore.dev>
References: <277529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277529/commits/59ebc555579b6f16118a2dac6c97db8b4ae3bb26
X-GitHub-Login: apeschar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When StateDirectory and DynamicUser are combined, systemd attempts to
move /var/lib/yggdrasil to /var/lib/private/yggdrasil. That does not
work for a mountpoint. At the same time, mounting
/var/lib/private/yggdrasil makes the script that generates
/var/lib/yggdrasil/keys.json do it in the wrong place.

Yggdrasil does not use /var/lib/yggdrasil for any state; therefore it is
unnecessary to pass it as StateDirectory.

To make keys.json accessible to the unit without the StateDirectory
option which causes it to be owned by the correct user, the file is
loaded via LoadCredential.

Finally, the config file preparation steps are improved to actually fail
on errors; as bash does not treat commands that contain $(...) calls
which fail as errors.
---
 nixos/modules/services/networking/yggdrasil.nix | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/networking/yggdrasil.nix b/nixos/modules/services/networking/yggdrasil.nix
index 514753687d69..536222ce83ba 100644
--- a/nixos/modules/services/networking/yggdrasil.nix
+++ b/nixos/modules/services/networking/yggdrasil.nix
@@ -171,14 +171,13 @@ in
 
           # prepare config file
           ${(if settingsProvided || configFileProvided || cfg.persistentKeys then
-            "echo "
-
+            "{ :;\n"
             + (lib.optionalString settingsProvided
-              "'${builtins.toJSON cfg.settings}'")
+              "echo ${lib.escapeShellArg (builtins.toJSON cfg.settings)}\n")
             + (lib.optionalString configFileProvided
-              "$(${binHjson} -c \"$CREDENTIALS_DIRECTORY/yggdrasil.conf\")")
-            + (lib.optionalString cfg.persistentKeys "$(cat ${keysPath})")
-            + " | ${pkgs.jq}/bin/jq -s add | ${binYggdrasil} -normaliseconf -useconf"
+              "${binHjson} -c \"$CREDENTIALS_DIRECTORY/yggdrasil.conf\"\n")
+            + (lib.optionalString cfg.persistentKeys "cat \"$CREDENTIALS_DIRECTORY/keys.json\"\n")
+            + "} | ${pkgs.jq}/bin/jq -s add | ${binYggdrasil} -normaliseconf -useconf"
           else
             "${binYggdrasil} -genconf") + " > /run/yggdrasil/yggdrasil.conf"}
 
@@ -191,12 +190,11 @@ in
           Restart = "always";
 
           DynamicUser = true;
-          StateDirectory = "yggdrasil";
           RuntimeDirectory = "yggdrasil";
           RuntimeDirectoryMode = "0750";
-          BindReadOnlyPaths = lib.optional cfg.persistentKeys keysPath;
           LoadCredential =
-            mkIf configFileProvided "yggdrasil.conf:${cfg.configFile}";
+            lib.optional configFileProvided "yggdrasil.conf:${cfg.configFile}"
+              ++ lib.optional cfg.persistentKeys "keys.json:${keysPath}";
 
           AmbientCapabilities = "CAP_NET_ADMIN CAP_NET_BIND_SERVICE";
           CapabilityBoundingSet = "CAP_NET_ADMIN CAP_NET_BIND_SERVICE";
