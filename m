From: =?utf-8?q?J=C3=A9r=C3=B4me_LOYET?= <822436+fatpat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] iSponsorBlockTV: package and service
Date: Thu, 09 May 2024 10:45:04 +0000
Message-ID: <310308.patch.33dccdc09b57@nixpkgs.nixlore.dev>
In-Reply-To: <310308@nixpkgs.nixlore.dev>
References: <310308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310308/commits/33dccdc09b5744de5076fb142b4ab9dffac98dd9
X-GitHub-Login: fatpat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/ids.nix                    |   2 +
 nixos/modules/module-list.nix                 |   1 +
 .../services/video/iSponsorBlockTV.nix        | 143 ++++++++++++++++++
 pkgs/by-name/is/iSponsorBlockTV/package.nix   |  55 +++++++
 4 files changed, 201 insertions(+)
 create mode 100644 nixos/modules/services/video/iSponsorBlockTV.nix
 create mode 100644 pkgs/by-name/is/iSponsorBlockTV/package.nix

diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
index f26917c0bad5..70ddc3b300f3 100644
--- a/nixos/modules/misc/ids.nix
+++ b/nixos/modules/misc/ids.nix
@@ -107,6 +107,7 @@ in
       #libvirtd = 67; # unused
       graphite = 68;
       #statsd = 69; # removed 2018-11-14
+      iSponsorBlockTV = 69;
       transmission = 70;
       postgres = 71;
       #vboxusers = 72; # unused
@@ -432,6 +433,7 @@ in
       libvirtd = 67;
       graphite = 68;
       #statsd = 69; # removed 2018-11-14
+      iSponsorBlockTV = 69;
       transmission = 70;
       postgres = 71;
       vboxusers = 72;
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 76ccf5a34109..3ee746b05f41 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1312,6 +1312,7 @@
   ./services/video/epgstation/default.nix
   ./services/video/go2rtc/default.nix
   ./services/video/frigate.nix
+  ./services/video/iSponsorBlockTV.nix
   ./services/video/mirakurun.nix
   ./services/video/photonvision.nix
   ./services/video/replay-sorcery.nix
diff --git a/nixos/modules/services/video/iSponsorBlockTV.nix b/nixos/modules/services/video/iSponsorBlockTV.nix
new file mode 100644
index 000000000000..1fbdd4acd7d5
--- /dev/null
+++ b/nixos/modules/services/video/iSponsorBlockTV.nix
@@ -0,0 +1,143 @@
+{ config, pkgs, lib, options, ... }:
+with lib;
+let
+  json = pkgs.formats.json {};
+  cfg = config.services.iSponsorBlockTV;
+  opt = options.services.iSponsorBlockTV;
+  deviceOpts = { ... }: {
+    options = {
+      screen_id = mkOption {
+        type = types.str;
+        description = "ID of the device";
+      };
+      name = mkOption {
+        type = types.str;
+        description = "Name of the device";
+      };
+      offset = mkOption {
+        type = types.int;
+        default = 0;
+        description = "offset of the device (not sure what's it's used for).";
+      };
+    };
+  };
+
+  confFile = json.generate "config.json" cfg.settings;
+
+in
+{
+  options = {
+    services.iSponsorBlockTV = {
+      enable = mkEnableOption "Enable iSponsorBlockTV";
+      package = mkPackageOption pkgs "iSponsorBlockTV" {};
+
+      dataDir = mkOption {
+        type = types.path;
+        default = "/var/lib/iSponsorBlockTV";
+        description = "Directory where to store configuration";
+      };
+
+      user = mkOption {
+        type = types.str;
+        default = "iSponsorBlockTV";
+        description = "User account under which iSponsorBlockTV runs.";
+      };
+
+      group = mkOption {
+        type = types.str;
+        default = "iSponsorBlockTV";
+        description = "group account under which iSponsorBlockTV runs.";
+      };
+
+      skip_ads = mkEnableOption "Skip ads whenever it's possible";
+      mute_ads = mkEnableOption "Mute ads";
+      skip_count_tracking = mkEnableOption "Skip count tracking";
+
+      settings = mkOption {
+        description = "iSponsorBlockTV settings";
+        default = {};
+        type = types.submodule {
+           freeformType = json.type;
+
+          options.apikey = mkOption {
+            type = types.str;
+            default = "";
+            description = "Youtube API key";
+          };
+
+          options.skip_categories = mkOption {
+            type = types.listOf (types.enum ([
+              "sponsor"
+              "selfpromo"
+              "intro"
+              "outro"
+              "music_offtopic"
+              "interaction"
+              "exclusive_access"
+              "poi_highlight"
+              "preview"
+              "filler"
+            ]));
+            default = [];
+            description = "List of categories to skip automatically";
+          };
+
+          options.devices = mkOption {
+            type = types.listOf (types.submodule deviceOpts);
+            default = [];
+            description = ''List of devices.
+              Run iSponsorBlockTV --data-dir /tmp --setup to link to your devices.
+              Check content of /tmp/config.json
+            '';
+          };
+        };
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+
+    environment.systemPackages = [ cfg.package ];
+
+    assertions = [
+      {
+        assertion = length cfg.settings.devices > 0;
+        message = "At least 1 device must be set in settings.devices";
+      }
+    ];
+
+    users.users = optionalAttrs (cfg.user == "iSponsorBlockTV") ({
+      iSponsorBlockTV = {
+        isSystemUser = true;
+        group = cfg.group;
+        uid = config.ids.uids.iSponsorBlockTV;
+        description = "iSponsorBlockTV user";
+        home = cfg.dataDir;
+        createHome = true;
+      };
+    });
+
+    users.groups = optionalAttrs (cfg.group == "iSponsorBlockTV") ({
+      iSponsorBlockTV = {
+        gid = config.ids.gids.iSponsorBlockTV;
+      };
+    });
+
+    systemd.services.iSponsorBlockTV = {
+      description = "Skip sponsor segments in YouTube videos playing on a YouTube TV device";
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network.target" ];
+
+      serviceConfig = {
+        WorkingDirectory = cfg.dataDir;
+        ExecStart = "${getExe cfg.package} --data-dir ${cfg.dataDir}";
+        User = cfg.user;
+        Group = cfg.group;
+      };
+
+      preStart = ''
+        ln -fs ${confFile} ${cfg.dataDir}/config.json
+      '';
+    };
+  };
+}
diff --git a/pkgs/by-name/is/iSponsorBlockTV/package.nix b/pkgs/by-name/is/iSponsorBlockTV/package.nix
new file mode 100644
index 000000000000..2dc64dcbf426
--- /dev/null
+++ b/pkgs/by-name/is/iSponsorBlockTV/package.nix
@@ -0,0 +1,55 @@
+{ lib
+, python3
+, fetchFromGitHub
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "iSponsorBlockTV";
+  version = "2.0.6";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "dmunozv04";
+    repo = "iSponsorBlockTV";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-Ovy5YLkhHxNLfn5ghTsN6lMs8EPfZvcPkIYS+BeB+zw=";
+  };
+
+  prePatch = ''
+    sed -i /argparse/d requirements.txt
+  '';
+
+  pythonRelaxDeps = [
+    "aiohttp"
+    "pyytlounge"
+    "rich"
+    "textual"
+  ];
+
+  nativeBuildInputs = with python3.pkgs; [
+    hatchling
+    hatch-requirements-txt
+    pythonRelaxDepsHook
+  ];
+
+  propagatedBuildInputs = with python3.pkgs; [
+    aiohttp
+    appdirs
+    async-cache
+    pyytlounge
+    rich
+    ssdp
+    textual
+    textual-slider
+    xmltodict
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/dmunozv04/iSponsorBlockTV";
+    changelog = "https://github.com/dmunozv04/iSponsorBlockTV/releases/tag/v${version}";
+    description = "Skip sponsor segments in YouTube videos playing on a YouTube TV device";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ jloyet ];
+    mainProgram = "iSponsorBlockTV";
+  };
+}
