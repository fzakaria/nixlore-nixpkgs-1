From: "Kevin Cox" <kevincox@kevincox.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos.jackett: Listen on localhost by default and add some options
Date: Tue, 16 Apr 2024 12:31:45 +0000
Message-ID: <304540.patch.dd8e476efe80@nixpkgs.nixlore.dev>
In-Reply-To: <304540@nixpkgs.nixlore.dev>
References: <304540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304540/commits/dd8e476efe80a0b3d26b8f37fcdc6c11fc2c3983
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The most notable change is a breaking change to listen on localhost by default. Previously this would require scrambling to enable an option in the unauthenticated web UI before an attacker did. The web UI is still unauthenticated by default but at least limiting access to localhost will reduce the accessibility significantly. This is not expected to affect many users as Jackett isn't really set up for public access, it offers no TLS capabilities. I suspect that most users are using it private with a reverse proxy. However it is definitely breaking so will need to be communicated. The fix is easy, these users can set `listenOnAllInterfaces = true` to declaratively and explicitly communicate this.

This additionally adds a few new options:

- `port` allows configuring the port. This also provides a convenient way to programatically access the default port. (And this mechanism is used for the firewall rules if enabled.) This will override any port configured in the web interface.
- `extraArgs` allows passing other arguments directly to the Jackett executable.

Additionally, this fixes encoding of `dataDir` into the command line if it contains uncommon characters.
---
 .../manual/release-notes/rl-2405.section.md   |  2 +
 nixos/modules/services/misc/jackett.nix       | 37 ++++++++++++++++++-
 2 files changed, 37 insertions(+), 2 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
index 9b57225de21a..a8d272a31c17 100644
--- a/nixos/doc/manual/release-notes/rl-2405.section.md
+++ b/nixos/doc/manual/release-notes/rl-2405.section.md
@@ -689,6 +689,8 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
 
 - `castopod` has some migration actions to be taken in case of a S3 setup. Some new features may also need some manual migration actions. See [https://code.castopod.org/adaures/castopod/-/releases](https://code.castopod.org/adaures/castopod/-/releases) for more informations.
 
+- `services.jackett` now listens on `localhost` by default. In order to listen on all interfaces set `services.jackett.listenOnAllInterfaces = true`. This option will override any option specified in the Web UI or via manually editing the config file. The port is now controlled via the `services.jackett.port` option. If you have customized the port you will need to manually configure this value or it will override the port you have selected.
+
 - `nextcloud-setup.service` no longer changes the group of each file & directory inside `/var/lib/nextcloud/{config,data,store-apps}` if one of these directories has the wrong owner group. This was part of transitioning the group used for `/var/lib/nextcloud`, but isn't necessary anymore.
 
 - `services.kavita` now uses the free-form option `services.kavita.settings` for the application settings file.
diff --git a/nixos/modules/services/misc/jackett.nix b/nixos/modules/services/misc/jackett.nix
index 8b5011ce0d81..09cb80462e0c 100644
--- a/nixos/modules/services/misc/jackett.nix
+++ b/nixos/modules/services/misc/jackett.nix
@@ -17,6 +17,22 @@ in
         description = "The directory where Jackett stores its data files.";
       };
 
+      listenOnAllInterfaces = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          If true, listen on all public interfacts. If false, the address from the "Local bind address" option in the web UI will be used.
+        '';
+      };
+
+      port = mkOption {
+        type = types.port;
+        default = 9117;
+        description = ''
+          TCP port where the UI and API listen.
+        '';
+      };
+
       openFirewall = mkOption {
         type = types.bool;
         default = false;
@@ -35,6 +51,17 @@ in
         description = "Group under which Jackett runs.";
       };
 
+      extraArgs = mkOption {
+        type = types.listOf types.str;
+        default = [ ];
+        example = [ "--Logging" "--Tracing" ];
+        description = ''
+          A list of extra command line arguments to pass to Jackett.
+
+          See [ConsoleOptions](https://github.com/Jackett/Jackett/blob/master/src/Jackett.Common/Models/Config/ConsoleOptions.cs) in the source code or `--help` to see available options.
+        '';
+      };
+
       package = mkPackageOption pkgs "jackett" { };
     };
   };
@@ -53,13 +80,19 @@ in
         Type = "simple";
         User = cfg.user;
         Group = cfg.group;
-        ExecStart = "${cfg.package}/bin/Jackett --NoUpdates --DataFolder '${cfg.dataDir}'";
+        ExecStart = lib.escapeShellArgs ([
+          (lib.getExe cfg.package)
+          "--NoUpdates"
+          "--DataFolder=${cfg.dataDir}"
+          "--Port=${toString cfg.port}"
+          (if cfg.listenOnAllInterfaces then "--ListenPublic" else "--ListenPrivate")
+        ] ++ cfg.extraArgs);
         Restart = "on-failure";
       };
     };
 
     networking.firewall = mkIf cfg.openFirewall {
-      allowedTCPPorts = [ 9117 ];
+      allowedTCPPorts = [ cfg.port ];
     };
 
     users.users = mkIf (cfg.user == "jackett") {
