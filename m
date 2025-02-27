From: "blockloop" <blockloop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: evremap only supports one device
Date: Thu, 27 Feb 2025 22:38:55 +0000
Message-ID: <385656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385656
X-GitHub-Login: blockloop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`services.evremap` currently only supports a single device. When I dock my laptop I use an external keyboard that also needs remapping.

The config should be updated to accept multiple evremap configs then move the `evremap.service` to `evremap@.service` and use %i in the Exec to map to the individual configs. Alternatively create `evremap-<name>.service`, etc. The implementation seems pretty straightforward to me.

The evremap repo has an open issue to allow many devices in a single config, but it has very little traction on it.

I'm relatively new to Nix but this is what I'm currently using for my second device:
```
{ pkgs, config, ... }:
{

  environment.etc."evremap-keychron.toml" = {
    text = ''
      device_name = "Keytron Keytron K2"
      phys = "usb-0000:00:14.0-2.4.1.1.4/input0"
      remap = []

      [[dual_role]]
      input = "KEY_CAPSLOCK"
      hold = ["KEY_LEFTCTRL"]
      tap = ["KEY_ESC"]

      [[dual_role]]
      input = "KEY_BACKSLASH"
      hold = ["KEY_LEFTMETA"]
      tap = ["KEY_BACKSLASH"]
    '';
  };

  systemd.services.evremap-keychron = {
    enable = true;
    description = "evremap keys for keychron";
    path = [
      pkgs.evremap
      pkgs.bash
    ];
    serviceConfig = {
      Type = "simple";
      ExecStart = ''${pkgs.bash}/bin/bash -c "${pkgs.evremap}/bin/evremap remap ${
        config.environment.etc."evremap-keychron.toml".source.outPath
      }";'';
      Restart = "always";
      RestartSec = "5";
    };
    wantedBy = [ "multi-user.target" ];
  };
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/385656
