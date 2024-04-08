From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/repart-image: supply explicit --architecture to repart
Date: Mon, 08 Apr 2024 13:57:39 +0000
Message-ID: <301581.rc1555893397@nixpkgs.nixlore.dev>
In-Reply-To: <301581.rc1555775541@nixpkgs.nixlore.dev>
References: <301581@nixpkgs.nixlore.dev> <301581.rc1555775541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301581#discussion_r1555893397
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/image/repart-image.nix b/nixos/modules/image/repart-image.nix
> @@ -41,6 +41,25 @@
>  }:
>  
>  let
> +  systemdArch = let
> +    inherit (stdenvNoCC) hostPlatform;
> +  in
> +    if hostPlatform.isAarch32 then "arm"

repart uses this table to identify architectures: https://github.com/systemd/systemd/blob/main/src/basic/architecture.c#L142

Docs are here: https://www.freedesktop.org/software/systemd/man/latest/systemd-repart.html#--architecture=ARCH

These identifiers are slightly different than other formats we have in lib (e.g. linuxArch, qemuArch, ubootArch). The most notable difference is `x86_64` vs `x86-64`.

I'd be happy to move this to `lib/systems/default` and that's a refactor we can easily do.
