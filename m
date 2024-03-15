From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/systemd-confinement: support ProtectSystem=/DynamicUser=
Date: Fri, 15 Mar 2024 01:23:19 +0000
Message-ID: <289593.c1998732689@nixpkgs.nixlore.dev>
In-Reply-To: <289593@nixpkgs.nixlore.dev>
References: <289593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289593#issuecomment-1998732689
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We still have the issue that we now deviate from the systemd documentation and so far nobody has either commented on [my proposal](https://github.com/NixOS/nixpkgs/pull/289593#discussion_r1501701403) (the "you" in that comment was meant in plural) and/or come up with a better idea.

Ah, sorry I thought that my comment about piggybacking on `PrivateTmp=` was clear enough. So, to be more precise, because I was able to depend on `serviceConfig.PrivateTmp` to set `serviceConfig.InaccessiblePaths` (via `config.systemd.packages`) I did not feel the need to add a `confinement.dynamicUser`, so I just followed the part about documenting, [in the option](https://github.com/ju1m/nixpkgs/blob/849490ce3ad79f30aca8c71a02b5843acaa3f5ed/nixos/modules/security/systemd-confinement.nix#L89-L94) and in [the `InaccessiblePaths=` config](https://github.com/ju1m/nixpkgs/blob/849490ce3ad79f30aca8c71a02b5843acaa3f5ed/nixos/modules/security/systemd-confinement.nix#L186-L191):
- `systemd-confinement`'s default behavior: recreating `PrivateTmp=false`,
- and how to get systemd's default behavior: by specifying `serviceConfig.PrivateTmp=true`, note the `serviceConfig` to be very specific that it has to be set at NixOS-level and not `config.systemd.packages`' level.

Anecdotically, I was able to understand what to expect and what to do from that new documentation after forgetting about all this for two weeks.
Yet, let me know if your concern about this is not yet solved in a satisfactory manner?
