From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] libtatsu: init, libimobiledevice-drvs: update all with minor rebuilds
Date: Fri, 18 Oct 2024 17:44:41 +0000
Message-ID: <349567.rc1806830910@nixpkgs.nixlore.dev>
In-Reply-To: <349567.rc1806828315@nixpkgs.nixlore.dev>
References: <349567@nixpkgs.nixlore.dev> <349567.rc1806828315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349567#discussion_r1806830910
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/id/ideviceinstaller/package.nix b/pkgs/by-name/id/ideviceinstaller/package.nix
> @@ -1,42 +1,47 @@
> [...]
>      libimobiledevice
>      libzip
> +    usbmuxd
>    ];
>  
>    # the package uses zip_get_num_entries, which is deprecated
> -  env.NIX_CFLAGS_COMPILE = toString [
> +  NIX_CFLAGS_COMPILE = toString [

Whoops, seems I've made a change that isn't the best. Could I ask why this is preferred? Afaict both will propagate as an env var for the derivation. Is this preferred due to its more explicit use of "env" to imply "as an env var"?

EDIT: fixed!
