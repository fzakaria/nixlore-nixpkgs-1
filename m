From: "bertof" <bertof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ```onedrive v2.5.3``` service does not exist
Date: Thu, 02 Jan 2025 16:14:07 +0000
Message-ID: <363336.c2568021114@nixpkgs.nixlore.dev>
In-Reply-To: <363336@nixpkgs.nixlore.dev>
References: <363336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363336#issuecomment-2568021114
X-GitHub-Login: bertof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm one of the maintainers. Running my own service was my solution as well. This is how I configured it with home-manager

```nix
{ pkgs, ... }:
let
  onedriveCmd = "${pkgs.onedrive}/bin/onedrive --monitor";
in
{
  systemd.user.services."onedrive" = {
    Unit = {
      Description = "OneDrive synchronization service";
      After = [ "network.target" ];
      PartOf = [ "default.target" ];
    };
    Install = {
      WantedBy = [ "default.target" ];
    };
    Service = {
      ExecStart = onedriveCmd;
      Restart = "always";
      RestartSec = "30s";
    };
  };
}
```

The `onedrive` executable should be run by the user, so this was the easier option for me.
You also need a first execution from the terminal for the initial login.

I'm not using this app frequently anymore (thankfully, MS is a mess). The systemd configurations that are packaged come from the upstream and can be disabled on the package if you don't want them.

To be honest I don't like user services to be enabled system-wide. Not sure which is the best option here.
