From: "kescherCode" <kescherCode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Drop kbrequest.target symlink
Date: Tue, 12 Aug 2025 16:44:29 +0000
Message-ID: <419015.rc2270538790@nixpkgs.nixlore.dev>
In-Reply-To: <419015.patch.a1545a073cf5@nixpkgs.nixlore.dev>
References: <419015@nixpkgs.nixlore.dev> <419015.patch.a1545a073cf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419015#discussion_r2270538790
X-GitHub-Login: kescherCode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/systemd-lib.nix b/nixos/lib/systemd-lib.nix
> @@ -524,7 +524,9 @@ rec {
>            # Stupid misc. symlinks.
>            ln -s ${cfg.defaultUnit} $out/default.target
>            ln -s ${cfg.ctrlAltDelUnit} $out/ctrl-alt-del.target
> -          ln -s rescue.target $out/kbrequest.target
> +          ${optionalString (cfg.kbrequestUnit != null) ''
> +            ln -s ${cfg.kbrequestUnit} $out/kbrequest.target
> +          ''}

possibly remove kbrequest.target in its entirety? see https://github.com/NixOS/nixpkgs/pull/419015#pullrequestreview-3111792107

```suggestion
```
