From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] formats.envvars: init
Date: Sun, 11 Feb 2024 23:43:05 +0000
Message-ID: <287633.rc1485690723@nixpkgs.nixlore.dev>
In-Reply-To: <287633.rc1485634557@nixpkgs.nixlore.dev>
References: <287633@nixpkgs.nixlore.dev> <287633.rc1485634557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287633#discussion_r1485690723
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -473,4 +473,56 @@ rec {
>      '') {};
>    };
>  
> +  envvars = {
> +    export ? false
> +  , listToStringSep ? ","
> +  , listToStringFn ? lib.concatStringsSep listToStringSep

Might also be good to allow not supporting list values at all. I expect some programs to not support notions of multiple values.

`pkgs.formats.ini` works like this.
