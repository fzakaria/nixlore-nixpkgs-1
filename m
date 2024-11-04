From: "bmillwood" <bmillwood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] factorio: use real instead of sample in download help; warn about credentials in store
Date: Mon, 04 Nov 2024 12:39:54 +0000
Message-ID: <351555.rc1827668423@nixpkgs.nixlore.dev>
In-Reply-To: <351555.patch.5c358db5d7c6@nixpkgs.nixlore.dev>
References: <351555@nixpkgs.nixlore.dev> <351555.patch.5c358db5d7c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351555#discussion_r1827668423
X-GitHub-Login: bmillwood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/factorio/package.nix b/pkgs/by-name/fa/factorio/package.nix
> @@ -40,45 +40,47 @@ let
> [...]
>  
> -      system.extraDependencies = [
> -        factorio.src
> -      ];
> +        system.extraDependencies = [
> +          factorio.src
> +        ];
>    '';

```suggestion
    '';
```
this should make nixfmt CI pass I think

though, if you make other changes too, probably just want to run nixfmt yourself, here are the instructions from the [failing check step](https://github.com/NixOS/nixpkgs/actions/runs/11654125139/job/32447276470?pr=351555):

```
pkgs/by-name/fa/factorio/package.nix: not formatted
Some new/changed Nix files are not properly formatted
Please go to the Nixpkgs root directory, run `nix-shell`, then:
nixfmt 'pkgs/by-name/fa/factorio/package.nix'
If you're having trouble, please ping [redacted, just in case @-pings work inside code blocks]
```
