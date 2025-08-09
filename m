From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] earlyoom: use upstream systemd service and add proper test
Date: Sat, 09 Aug 2025 16:50:38 +0000
Message-ID: <331580.c3171916126@nixpkgs.nixlore.dev>
In-Reply-To: <331580@nixpkgs.nixlore.dev>
References: <331580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331580#issuecomment-3171916126
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems this change broke my custom command line:

```ini
  # earlyoom now accepts `-m/s PERCENT[,KILL_PERCENT]` with a comma,
  # but NixOS does not allow us to configure the behind-the-comma part,
  # so we manually override the `ExecStart` line.
  # We need `-s 100,100`, because by default the behind-the-comma part
  # is half of the before-the-comma part, so even if you set `freeSwapThreshold = 100`,
  # it will translate to `-s 100,50`, so earlyoom would only start killing
  # after 50% of the swap is full, which can take forever to happen.
  # See https://github.com/NixOS/nixpkgs/issues/83504
  systemd.services.earlyoom.serviceConfig.ExecStart = lib.mkForce "${pkgs.earlyoom}/bin/earlyoom -m 5 -s 100,100";
```

Error:

```
earlyoom.service: Service has more than one ExecStart= setting, which is only allowed for Type=oneshot services. Refusing.
```

Indeed in `systemctl cat earlyoom.service`:

```ini
# /etc/systemd/system/earlyoom.service
...
[Service]
...
ExecStart=/nix/store/1zsh129hnc8xmqdibxw0bzx00qmnhk01-earlyoom-1.8.2/bin/earlyoom $EARLYOOM_ARGS

...

# /nix/store/0sjyhph4j58ly026w6kmjppkwmfifbvp-system-units/earlyoom.service.d/overrides.conf
...
[Service]
...
ExecStart=/nix/store/1zsh129hnc8xmqdibxw0bzx00qmnhk01-earlyoom-1.8.2/bin/earlyoom -m 5 -s 100,100
```

It looks like I will be able to fix it with `$EARLYOOM_ARGS`, or even better, this commit: https://github.com/ncfavier/nixpkgs/commit/d2119fbea264d94b48daf2d45c627b0c97f69568

```nix
    freeSwapThreshold = 100; # percent
    freeSwapKillThreshold = 100; # see https://github.com/NixOS/nixpkgs/issues/83504
```

---

But the fact that `mkForce` in general does no longer work is annoying. Apparently system `overrides.conf` suggest resetting in [Example 2. Overriding vendor settings](https://www.freedesktop.org/software/systemd/man/latest/systemd.unit.html#id-1.14.3):

> for drop-in files, if one wants to remove entries from a setting that is parsed as a list (and is not a dependency), such as AssertPathExists= (or e.g. ExecStart= in service units), one needs to first clear the list before re-adding all entries except the one that is to be removed

So my workaround:

```nix
  # earlyoom now accepts `-m/s PERCENT[,KILL_PERCENT]` with a comma,
  # but NixOS does not allow us to configure the behind-the-comma part,
  # so we manually override the `ExecStart` line.
  # From NixOS >= 25.05 commit
  #     https://github.com/NixOS/nixpkgs/commit/b22d47a1b878c611e2efcac41b7fa09b93513e45
  # the upstream earlyoom systemd unit file is used, and NixOS's settings
  # go into an `overrides.conf` file, so we have to follow
  # [Example 2. Overriding vendor settings](https://www.freedesktop.org/software/systemd/man/latest/systemd.unit.html#id-1.14.3)
  # to override it:
  #     for drop-in files, if one wants to remove entries from a setting that
  #     is parsed as a list (and is not a dependency),
  #     such as AssertPathExists= (or e.g. ExecStart= in service units),
  #     one needs to first clear the list before re-adding all entries
  #     except the one that is to be removed
  # We need `-s 100,100`, because by default the behind-the-comma part
  # is half of the before-the-comma part, so even if you set `freeSwapThreshold = 100`,
  # it will translate to `-s 100,50`, so earlyoom would only start killing
  # after 50% of the swap is full, which can take forever to happen.
  # See https://github.com/NixOS/nixpkgs/issues/83504
  systemd.services.earlyoom.serviceConfig.ExecStart = [
    "" # to allow overriding "list" type lines in `overrides.conf`, see comment above
    "${pkgs.earlyoom}/bin/earlyoom -m 5 -s 100,100"
  ];
```

So that explains how it can be done if needed.
