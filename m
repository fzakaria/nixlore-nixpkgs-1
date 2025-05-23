From: "Atemo-C" <Atemo-C@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [NixOS] Suspend not working on Lenovo ThinkPad L510
Date: Fri, 23 May 2025 13:49:51 +0000
Message-ID: <409934.c2904490687@nixpkgs.nixlore.dev>
In-Reply-To: <409934@nixpkgs.nixlore.dev>
References: <409934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409934#issuecomment-2904490687
X-GitHub-Login: Atemo-C
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried to make overrides to make all suspend/sleep/systemctl suspend calls to use pm-suspend instead, but have not succeeded in doing so. This is most certainly a skill issue on my part, and I welcome any help.

It was, indeed, a skill issue. I only needed to add an Environment entry to make it work.

```nix
{ config, pkgs, ... }: {

  environment.systemPackages = [ pkgs.pmutils ];

  systemd.services."systemd-suspend" = {
    description = "System Suspend with pm-suspend";
    serviceConfig = {
      Type = "oneshot";
      Environment = "PATH=${pkgs.pmutils}/bin";
      ExecStart = [
        ""
        "${pkgs.pmutils}/bin/pm-suspend"
      ];
    };
  };

}
```

This allows `systemctl suspend` calls to use `pm-suspend` instead, and whilst this does not fix the underlying issue, it is a decent workaround for now.

I will continue to try to debug why `systemctl suspend` on its own does not work, and I suspect some quirks/workarounds and suspend methods that `pm-suspend` uses might work around some firmware bugs or other present on this ThinkPad L510.
