From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xivlauncher: init module, add gamemode support
Date: Thu, 10 Apr 2025 17:03:56 +0000
Message-ID: <396815.rc2037885965@nixpkgs.nixlore.dev>
In-Reply-To: <396815.patch.b5b1c6d6c93f@nixpkgs.nixlore.dev>
References: <396815@nixpkgs.nixlore.dev> <396815.patch.b5b1c6d6c93f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396815#discussion_r2037885965
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xi/xivlauncher/package.nix b/pkgs/by-name/xi/xivlauncher/package.nix
> @@ -72,7 +73,7 @@ buildDotnetModule rec {
>        let
>          steam-run =
>            (steam.override {
> -            extraPkgs = pkgs: [ pkgs.libunwind ];
> +            extraPkgs = pkgs: [ pkgs.libunwind ] ++ lib.optional useGameMode pkgs.gamemode;

an alternative suggestion: how heavy is gamemode? could we just enable support for it unconditionally?

```
$ comm -13 (nix-store -qR /nix/store/p0czcsdha9z6qpgkp83cb6sw81qwsmqy-XIVLauncher-1.1.2 | sort | psub) (nix-store -qR /nix/store/y9b1i0q7bljc2wi85bn7vvdahpw5wll8-gamemode-1.8.2 | sort | psub) | tee /dev/stderr | xargs du -chs | rg total
/nix/store/0a53rfsqdi8qbz2672881i08m5zr5k79-gamemode-1.8.2-lib
/nix/store/844qmc1js32nznpd0g6lh8x7sbl71b33-inih-58
/nix/store/qv7v5y1yn5mz1w3g6xc638y83x4cdy4w-gamemode-1.8.2-lib
/nix/store/y9b1i0q7bljc2wi85bn7vvdahpw5wll8-gamemode-1.8.2
552K	total
```

if that's accurate, and there are no license problems with gamemode or any dependencies, I think we should just do that, tbh.
