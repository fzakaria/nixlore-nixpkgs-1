From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ukmm: 0.12.1 -> 0.13.0
Date: Mon, 29 Jul 2024 19:48:59 +0000
Message-ID: <330878.rc1695777790@nixpkgs.nixlore.dev>
In-Reply-To: <330878.rc1695415769@nixpkgs.nixlore.dev>
References: <330878@nixpkgs.nixlore.dev> <330878.rc1695415769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330878#discussion_r1695777790
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/ukmm/default.nix b/pkgs/tools/games/ukmm/default.nix
> @@ -6,27 +6,28 @@
> [...]
>      repo = pname;
>      rev = "refs/tags/v${version}";
> -    hash = "sha256-YnF0gn2JihZKkDBwI6Odne2CW8k2trQJiPbxMrtI8Gg=";
> +    hash = "sha256-IhVpsDdFpeE27GY+2iZyAmXjS6F8S4ME09SneQCSuZg=";
>    };
>  
>    cargoLock = {
>      lockFile = ./Cargo.lock;

Right now it's not possible to use `cargoHash`/`fetchCargoTarball` for ukmm:

```
ERROR: The Cargo.lock contains git dependencies

This is currently not supported in the fixed-output derivation fetcher.
Use cargoLock.lockFile / importCargoLock instead.
```
