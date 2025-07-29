From: "rcambrj" <rcambrj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DRBD systemd service cannot start
Date: Tue, 29 Jul 2025 10:09:48 +0000
Message-ID: <347908.c3131721887@nixpkgs.nixlore.dev>
In-Reply-To: <347908@nixpkgs.nixlore.dev>
References: <347908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347908#issuecomment-3131721887
X-GitHub-Login: rcambrj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tpdns90321 thanks for the code snippet, although I found that drbd would still not start for me.

I actually don't know how you came up with the list of dependencies (I just get an ambiguous "Can not exec" error), but it seems that `systemd.services.*.path` also accepts a list of packages where both `bin` and `sbin` will be exposed. This works for me:

```
  systemd.services.drbd = {
    path = with pkgs; [ drbd coreutils util-linux systemd ];
    serviceConfig = {
      Type = "oneshot";
      Restart = "on-failure";
      RemainAfterExit = "true";
    };
  };
```

This should probably be fixed in the package rather than the systemd unit, but as a workaround: if it works it works.
