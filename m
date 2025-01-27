From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/paperless: move paperless-manage to proper systemPackage
Date: Mon, 27 Jan 2025 19:32:55 +0000
Message-ID: <367496.rc1931085212@nixpkgs.nixlore.dev>
In-Reply-To: <367496.patch.36a3c6c11df8@nixpkgs.nixlore.dev>
References: <367496@nixpkgs.nixlore.dev> <367496.patch.36a3c6c11df8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367496#discussion_r1931085212
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -335,7 +346,9 @@ in
>        environment = env;
>  
>        preStart = ''
> -        ln -sf ${manage} ${cfg.dataDir}/paperless-manage
> +        # remove old papaerless-manage symlink
> +        # TODO: drop with NixOS 25.11
> +        [[ -L ${cfg.dataDir}/paperless-manage ]] && rm ${cfg.dataDir}/paperless-manage

```suggestion
        [[ -L '${cfg.dataDir}/paperless-manage' ]] && rm '${cfg.dataDir}/paperless-manage'
```
`dataDir` can contain spaces.
