From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: make it easier to override Persistent setting of timers
Date: Fri, 21 Feb 2025 10:43:52 +0000
Message-ID: <373318.c2674206234@nixpkgs.nixlore.dev>
In-Reply-To: <373318@nixpkgs.nixlore.dev>
References: <373318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373318#issuecomment-2674206234
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I was going trough the git history of zfs related files to try and find a relevant reviewer.

Mostly for consistency, now I have

```
  services.zfs.autoScrub = {
    enable = true;
    interval = "weekly";
    # persistent = false;
    randomizedDelaySec = "0s";
    pools = [ ];
  };

  systemd.timers.zfs-scrub.timerConfig.Persistent = lib.mkForce false;
```

where `randomizedDelaySec` is available as an option even though that is also a 1:1 mapping (minus the first capital letter), and I have to set `Persistent` somewhere else and use `mkForce` for it. Or I guess combine those two and `mkForce` both.

Would it be more acceptable to make a different PR to make these "passthrough" options `mkDefault` so at least I don't have to `mkForce` things on the user end?
