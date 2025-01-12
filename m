From: "Mathieu Fenniak" <mathieu@fenniak.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/mdcheck: init module
Date: Sun, 12 Jan 2025 15:26:55 +0000
Message-ID: <373222.patch.0486e82f3569@nixpkgs.nixlore.dev>
In-Reply-To: <373222@nixpkgs.nixlore.dev>
References: <373222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373222/commits/0486e82f35697169f974c07424ea496eb3816aa2
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Simon Bruder <simon@sbruder.de>
---
 .../manual/release-notes/rl-2505.section.md   |  2 +
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/services/hardware/mdcheck.nix   | 67 +++++++++++++++++++
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/mdcheck.nix                       | 54 +++++++++++++++
 pkgs/by-name/md/mdadm4/package.nix            | 31 ++++++++-
 6 files changed, 155 insertions(+), 1 deletion(-)
 create mode 100644 nixos/modules/services/hardware/mdcheck.nix
 create mode 100644 nixos/tests/mdcheck.nix

diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
index 97e0ca92469f..897ed9ecf5b6 100644
--- a/nixos/doc/manual/release-notes/rl-2505.section.md
+++ b/nixos/doc/manual/release-notes/rl-2505.section.md
@@ -73,6 +73,8 @@
 
 - [Whoogle Search](https://github.com/benbusby/whoogle-search), a self-hosted, ad-free, privacy-respecting metasearch engine. Available as [services.whoogle-search](options.html#opt-services.whoogle-search.enable).
 
+- `mdcheck`, which allows configuring periodic mdadm RAID scrubs. Available as [services.mdcheck](options.html#opt-services.mdcheck).
+
 - [agorakit](https://github.com/agorakit/agorakit), an organization tool for citizens' collectives. Available with [services.agorakit](options.html#opt-services.agorakit.enable).
 
 - [vivid](https://github.com/sharkdp/vivid), a generator for LS_COLOR. Available as [programs.vivid](#opt-programs.vivid.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index b5b6fd8c0e2f..74d76bae58d4 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -619,6 +619,7 @@
   ./services/hardware/lirc.nix
   ./services/hardware/nvidia-container-toolkit
   ./services/hardware/monado.nix
+  ./services/hardware/mdcheck.nix
   ./services/hardware/nvidia-optimus.nix
   ./services/hardware/openrgb.nix
   ./services/hardware/pcscd.nix
diff --git a/nixos/modules/services/hardware/mdcheck.nix b/nixos/modules/services/hardware/mdcheck.nix
new file mode 100644
index 000000000000..d9651b570f3e
--- /dev/null
+++ b/nixos/modules/services/hardware/mdcheck.nix
@@ -0,0 +1,67 @@
+{ config, lib, ... }:
+let
+  cfg = config.services.mdcheck;
+  inherit (lib)
+    mkEnableOption
+    mkIf
+    mkOption
+    types
+    ;
+in
+{
+  options.services.mdcheck = {
+    enable = mkEnableOption ''
+      mdcheck timers that run regular full scrubs of the md devices.
+      These processes can also cause high I/O utilization;
+      the configuration option `boot.kernel.sysctl."dev.raid.speed_limit_max"`
+      can be used to limit the I/O utilization of the mdcheck processes.
+    '';
+
+    checkStart = mkOption {
+      type = types.str;
+      default = "Sun *-*-1..7 1:00:00";
+      description = ''
+        systemd OnCalendar expression for when to start an mdcheck operation.
+        The default is to begin on the first Sunday of every month at 1am.
+      '';
+    };
+
+    checkDuration = mkOption {
+      type = types.str;
+      default = "6 hours";
+      description = ''
+        When mdcheck starts to execute, this option controls how long should
+        be spent on the scrub operation before stopping.
+        The default configuration is to scrub for 6 hours, then pause.
+
+        The format of this string must be understood by `date --date`.
+      '';
+    };
+
+    checkContinue = mkOption {
+      type = types.str;
+      default = "1:05:00";
+      description = ''
+        systemd OnCalendar expression for when to continue an in-progress
+        mdcheck operation that was paused after `duration` time passed.
+        The default is to start at 1:05am every day.
+        If there is no in-progress operation then nothing will be started.
+      '';
+    };
+  };
+
+  config = mkIf cfg.enable {
+    systemd.timers.mdcheck_start = {
+      wantedBy = [ "timers.target" ];
+      timerConfig.OnCalendar = cfg.checkStart;
+    };
+    systemd.timers.mdcheck_continue = {
+      wantedBy = [ "timers.target" ];
+      timerConfig.OnCalendar = cfg.checkContinue;
+    };
+    systemd.services.mdcheck_start.environment.MDADM_CHECK_DURATION = cfg.checkDuration;
+    systemd.services.mdcheck_continue.environment.MDADM_CHECK_DURATION = cfg.checkDuration;
+  };
+
+  meta.maintainers = with lib.maintainers; [ sbruder ];
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 56653b64e5c7..27934d10906b 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -592,6 +592,7 @@ in {
   mautrix-meta-postgres = handleTest ./matrix/mautrix-meta-postgres.nix {};
   mautrix-meta-sqlite = handleTest ./matrix/mautrix-meta-sqlite.nix {};
   mattermost = handleTest ./mattermost.nix {};
+  mdcheck = handleTest ./mdcheck.nix {};
   mealie = handleTest ./mealie.nix {};
   mediamtx = handleTest ./mediamtx.nix {};
   mediatomb = handleTest ./mediatomb.nix {};
diff --git a/nixos/tests/mdcheck.nix b/nixos/tests/mdcheck.nix
new file mode 100644
index 000000000000..308b2781c9f7
--- /dev/null
+++ b/nixos/tests/mdcheck.nix
@@ -0,0 +1,54 @@
+import ./make-test-python.nix {
+  name = "mdcheck";
+  meta = { };
+
+  nodes.machine = {
+    virtualisation = {
+      emptyDiskImages = [
+        16
+        16
+        16
+      ];
+    };
+    boot.swraid = {
+      enable = true;
+      mdadmConf = ''
+        ARRAY /dev/md0 devices=/dev/vdb,/dev/vdc,/dev/vdd
+      '';
+    };
+    services.mdcheck.enable = true;
+  };
+
+  testScript = ''
+    machine.require_unit_state("mdcheck_start.timer", "active")
+    machine.require_unit_state("mdcheck_start.service", "inactive")
+    machine.require_unit_state("mdcheck_continue.timer", "active")
+    machine.require_unit_state("mdcheck_continue.service", "inactive")
+
+    # ensure timers don't interfere with test script
+    machine.systemctl("disable mdcheck_start.timer")
+    machine.systemctl("disable mdcheck_continue.timer")
+
+    # Create a raid
+    machine.succeed("mdadm --create --force /dev/md0 -n 3 --level=raid5 /dev/vdb /dev/vdc /dev/vdd")
+    machine.wait_until_succeeds('[[ "$(cat /sys/devices/virtual/block/md0/md/sync_action)" = "idle" ]]')
+
+    # Reboot to ensure last_sync_action is cleared to none
+    machine.shutdown()
+    machine.start()
+    machine.wait_for_unit("multi-user.target")
+
+    last_sync_action = machine.succeed("cat /sys/devices/virtual/block/md0/md/last_sync_action")
+    if last_sync_action.strip() != "none":
+      raise Exception("last_sync_action expected none, but was %s" % last_sync_action)
+
+    # note: mdcheck takes at least 2 minutes even though the check operation is
+    # a few seconds; the mdcheck script only checks the array status every 2 min
+    machine.systemctl("start mdcheck_start.service")
+    machine.require_unit_state("mdcheck_start.service", "inactive") # not failed
+
+    last_sync_action = machine.succeed("cat /sys/devices/virtual/block/md0/md/last_sync_action")
+    if last_sync_action.strip() != "check":
+      raise Exception("last_sync_action expected check, but was %s" % last_sync_action)
+  '';
+}
diff --git a/pkgs/by-name/md/mdadm4/package.nix b/pkgs/by-name/md/mdadm4/package.nix
index 082ddb9d57ba..e669c257192b 100644
--- a/pkgs/by-name/md/mdadm4/package.nix
+++ b/pkgs/by-name/md/mdadm4/package.nix
@@ -4,9 +4,13 @@
   util-linux,
   coreutils,
   fetchurl,
+  findutils,
+  gnugrep,
   groff,
+  makeWrapper,
   system-sendmail,
   udev,
+  nixosTests,
 }:
 
 stdenv.mkDerivation rec {
@@ -57,7 +61,10 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ udev ];
 
-  nativeBuildInputs = [ groff ];
+  nativeBuildInputs = [
+    groff
+    makeWrapper
+  ];
 
   postPatch = ''
     sed -e 's@/lib/udev@''${out}/lib/udev@' \
@@ -69,12 +76,34 @@ stdenv.mkDerivation rec {
         *.rules
   '';
 
+  postInstall = ''
+    install -D -m 755 misc/mdcheck $out/bin/mdcheck
+
+    wrapProgram $out/bin/mdcheck \
+      --prefix PATH : $out/bin:${
+        lib.makeBinPath [
+          coreutils
+          util-linux
+          findutils
+          gnugrep
+        ]
+      }
+
+    substituteInPlace $out/lib/systemd/system/mdcheck_{start,continue}.service \
+      --replace-fail "/usr/share/mdadm/mdcheck" "$out/bin/mdcheck"
+
+    substituteInPlace $out/lib/systemd/system/mdmonitor.service \
+      --replace-fail "ExecStartPre=-/usr/lib/mdadm/mdadm_env.sh" ""
+  '';
+
   # This is to avoid self-references, which causes the initrd to explode
   # in size and in turn prevents mdraid systems from booting.
   postFixup = ''
     grep -r $out $out/bin && false || true
   '';
 
+  passthru.tests.mdcheck = nixosTests.mdcheck;
+
   meta = with lib; {
     description = "Programs for managing RAID arrays under Linux";
     homepage = "https://git.kernel.org/pub/scm/utils/mdadm/mdadm.git";
