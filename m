From: "body20002" <body20002@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nvidia: intermittent suspend resume failure on proprietary drivers due to systemd freezing
Date: Sun, 14 Sep 2025 22:09:19 +0000
Message-ID: <371058.c3289958668@nixpkgs.nixlore.dev>
In-Reply-To: <371058@nixpkgs.nixlore.dev>
References: <371058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371058#issuecomment-3289958668
X-GitHub-Login: body20002
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this issue is present in amd gpu too, so I guess the gpu is not related. I've seen that this is an issue with systemd itself since v256, some people reported that v255 doesn't have this issue but it too old and couldn't downgrade.

https://github.com/systemd/systemd/issues/37590

I found this to be working
```nix
  systemd.services = builtins.listToAttrs (map (service: {
      name = service;
      value.environment.SYSTEMD_SLEEP_FREEZE_USER_SESSIONS = "false";
    }) [
      "systemd-suspend"
      "systemd-hibernate"
      "systemd-hybrid-sleep"
      "systemd-suspend-then-hibernate-sleep"
    ]);
```
