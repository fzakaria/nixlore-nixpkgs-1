From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix: move nix.nixPath into nix.settings.nix-path
Date: Sun, 25 Aug 2024 16:49:35 +0000
Message-ID: <336545.rc1730394459@nixpkgs.nixlore.dev>
In-Reply-To: <336545.patch.4dfb0333450e@nixpkgs.nixlore.dev>
References: <336545@nixpkgs.nixlore.dev> <336545.patch.4dfb0333450e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336545#discussion_r1730394459
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/nix-channel.nix b/nixos/modules/config/nix-channel.nix
> @@ -92,7 +66,7 @@ in
>      # NIX_PATH has a non-empty default according to Nix docs, so we don't unset
>      # it when empty.
>      environment.sessionVariables = {
> -      NIX_PATH = cfg.nixPath;
> +      NIX_PATH = cfg.settings.nix-path;

With Nix >=2.4 it is possible and preferable to remove this definition altogether, so that `nix-path` from `/etc/nix/nix.conf` takes effect.
It's preferable because `sessionVariables` require a logout to change, whereas the updated file takes effect on the next Nix invocation.
That's probably something for another PR.
