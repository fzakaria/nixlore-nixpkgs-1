From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/forgejo: Small cleanups and service capability changes
Date: Wed, 24 Apr 2024 15:26:18 +0000
Message-ID: <306457.rc1578085673@nixpkgs.nixlore.dev>
In-Reply-To: <306457.patch.3069a99eaa02@nixpkgs.nixlore.dev>
References: <306457@nixpkgs.nixlore.dev> <306457.patch.3069a99eaa02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306457#discussion_r1578085673
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/forgejo.nix b/nixos/modules/services/misc/forgejo.nix
> @@ -621,14 +627,10 @@ in
>        environment = {
>          USER = cfg.user;
>          HOME = cfg.stateDir;
> -        # `GITEA_` prefix until https://codeberg.org/forgejo/forgejo/issues/497
> -        # is resolved.
> -        GITEA_WORK_DIR = cfg.stateDir;
> -        GITEA_CUSTOM = cfg.customDir;

We still need those.

The comment was referencing the `GITEA_` prefix instead of `FORGEJO_`.
You are right that https://codeberg.org/forgejo/forgejo/issues/497 has been resolved for quite some months now.

But this just means we can now use
```nix
        FORGEJO_WORK_DIR = cfg.stateDir;
        FORGEJO_CUSTOM = cfg.customDir;
```
