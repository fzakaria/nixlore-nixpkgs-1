From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switch-to-configuration.pl: Fix timers resulting in old unit running
Date: Tue, 30 Apr 2024 20:07:21 +0000
Message-ID: <307562.c2087015893@nixpkgs.nixlore.dev>
In-Reply-To: <307562@nixpkgs.nixlore.dev>
References: <307562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307562#issuecomment-2087015893
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since this is a tricky problem I wrote a regression test, feel free to include it
```nix
import ./make-test-python.nix ({ pkgs, ... }: {
  name = "nixos-rebuild-timers";

  nodes = {
    machine = { lib, pkgs, ... }: {
      imports = [
        ../modules/profiles/installation-device.nix
        ../modules/profiles/base.nix
      ];

      nix.settings = {
        substituters = lib.mkForce [ ];
        hashed-mirrors = null;
        connect-timeout = 1;
      };

      system.includeBuildDependencies = true;

      system.extraDependencies = [
        # Not part of the initial build apparently?
        pkgs.grub2
      ];

      virtualisation = {
        cores = 2;
        memorySize = 4096;
      };

      systemd.services.dostuff = {
        script = "while true; do echo a > /tmp/a; sleep 1; done";
        startAt = "*:*"; # every second, in practice it seems rate limited to 30s
        serviceConfig.Type="simple";
      };

      # this service ensures that switching takes at least 60s, enough time for
      # dostuff.timer to fire
      systemd.services.delaySwitch = {
        script = "echo delaySwitch started";
        postStop = "echo start sleeping; sleep 60; echo stop sleeping";
        serviceConfig.Type="oneshot";
        serviceConfig.RemainAfterExit=true;
        wantedBy = [ "multi-user.target" ];
      };
    };
  };

  testScript =
    let
      configFile = pkgs.writeText "configuration.nix" ''
        { lib, pkgs, ... }: {
          imports = [
            ./hardware-configuration.nix
            <nixpkgs/nixos/modules/testing/test-instrumentation.nix>
          ];

          boot.loader.grub = {
            enable = true;
            device = "/dev/vda";
            forceInstall = true;
          };

          documentation.enable = false;

      systemd.services.dostuff = {
        script = "echo b > /tmp/a";
        startAt = "*:*"; # every second
        serviceConfig.Type="oneshot";
      };

      systemd.services.delaySwitch = {
        script = "echo delaySwitch changed";
        postStop = "echo start sleeping; sleep 60; echo stop sleeping";
        serviceConfig.Type="oneshot";
        serviceConfig.RemainAfterExit=true;
        wantedBy = [ "multi-user.target" ];
      };

        }
      '';

    in
    ''
      machine.start()
      machine.succeed("udevadm settle")
      machine.wait_for_unit("multi-user.target")

      machine.succeed("nixos-generate-config")
      machine.copy_from_host(
          "${configFile}",
          "/etc/nixos/configuration.nix",
      )

      with subtest("Switch to the base system"):
          machine.succeed("nixos-rebuild switch")

      machine.wait_until_succeeds("grep b /tmp/a")

    '';
})
```
