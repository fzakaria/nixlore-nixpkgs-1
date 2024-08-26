From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-cloudwatch-agent: init at 1.300049.1
Date: Mon, 26 Aug 2024 21:27:12 +0000
Message-ID: <337212.c2311129787@nixpkgs.nixlore.dev>
In-Reply-To: <337212@nixpkgs.nixlore.dev>
References: <337212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337212#issuecomment-2311129787
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried writing the service module and it seems like this might be a little complicated. The following doesn't work:
```nix
{ lib, pkgs, config, ... }:
let
  cfg = config.services.amazon-cloudwatch-agent;
in
{
  options.services.amazon-cloudwatch-agent = {
    enable = lib.mkEnableOption "amazon-cloudwatch-agent";
    package = lib.mkPackageOption pkgs "amazon-cloudwatch-agent" { };
    settings = lib.mkOption {
      type = types.submodule {
        freeformType = (pkgs.formats.json { }).type;
      };
      default = { };
      description = ''
        Amazon CloudWatch Agent configuration. See
        <https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch-Agent-Configuration-File-Details.html>
        for supported values.
      '';
    };
  };

  # See https://github.com/aws/amazon-cloudwatch-agent/blob/v1.300045.0/packaging/dependencies/amazon-cloudwatch-agent.service.
  config = lib.mkIf cfg.enable {
    systemd.services.amazon-cloudwatch-agent = {
      description = "Amazon CloudWatch Agent";
      after = [ "network.target" ];
      wantedBy = [ "multi-user.target" ];
      serviceConfig = {
        Type = "simple";
        # TODO: "start-amazon-cloudwatch-agent" assumes the agent is installed at "/opt/aws/amazon-cloudwatch-agent".
        #
        # It's inconvenient to use "amazon-cloudwatch-agent" directly since "start-amazon-cloudwatch-agent" calls
        # "config-translator" to translate the JSON configuration into separate TOML (for CloudWatch Logs + Metrics)
        # and YAML (for X-Ray traces) configuration files. This doesn't seem to be a 1:1 transformation.
        ExecStart = "${cfg.package}/bin/start-amazon-cloudwatch-agent";
        KillMode = "process";
        Restart = "on-failure";
        RestartSec = "60s";
      };
    };
  };

  environment.etc."amazon-cloudwatch-agent/amazon-cloudwatch-agent.json".text = toJSON cfg.settings;
}
```
The problem is `start-amazon-cloudwatch-agent` which hardcodes the expected package installation path as `/opt/aws/amazon-cloudwatch-agent`. This is used to derive other binary paths and generated output file paths.

https://github.com/aws/amazon-cloudwatch-agent/blob/v1.300045.0/tool/paths/paths_unix.go#L12

`start-amazon-cloudwatch-agent` is unfortunately not just a simple wrapper program that calls `amazon-cloudwatch-agent` with pre-defined arguments. It runs `config-translator` to translate `/opt/aws/amazon-cloudwatch-agent/etc/amazon-cloudwatch-agent.json` into:

* `/opt/aws/amazon-cloudwatch-agent/etc/amazon-cloudwatch-agent.toml`
   * For CloudWatch Logs + Metrics.
* `/opt/aws/amazon-cloudwatch-agent/etc/amazon-cloudwatch-agent.yaml`
   * For X-Ray traces.

These don't seem to be 1:1 translations either (there may be some key renames).

We'll probably need to ask upstream to provide the following options:

* Installation directory.
   * Where the package is installed.
   * Maybe they can switch to relative paths for executing `config-translator` and `amazon-cloudwatch-agent` instead or get the current directory? Then this won't be needed at all.
* Input JSON configuration file path.
   * Input `amazon-cloudwatch-agent.json`.
   * This is something NixOS users would control with `services.amazon-cloudwatch-agent.settings` and we'd write to `/etc/amazon-cloudwatch-agent/amazon-cloudwatch-agent.json`.
* Runtime output directory.
   * Where to write `amazon-cloudwatch-agent.toml`, `amazon-cloudwatch-agent.yaml`, `amazon-cloudwatch-agent.env`, `amazon-cloudwatch-agent.pid`, etc.
   * This has to be a mutable directory in NixOS.
      * Probably `/run/amazon-cloudwatch-agent`. `/etc` can be immutable if `system.etc.overlay.mutable` is set to `false` ([docs](https://search.nixos.org/options?channel=unstable&show=system.etc.overlay.mutable)).

Alternatively, they might want to have `amazon-cloudwatch-agent` accept the unified JSON configuration directly and work with it in memory instead of writing out intermediary results to other files (though they still want to write out their optional PID file somewhere). I'm not sure why these derived configuration files need to exist.

---

Going to swap this PR to a draft in the meanwhile.
