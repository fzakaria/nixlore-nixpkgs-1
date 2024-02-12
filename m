From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] formats.envvars: init
Date: Mon, 12 Feb 2024 16:41:43 +0000
Message-ID: <287633.rc1486471837@nixpkgs.nixlore.dev>
In-Reply-To: <287633.rc1485634557@nixpkgs.nixlore.dev>
References: <287633@nixpkgs.nixlore.dev> <287633.rc1485634557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287633#discussion_r1486471837
X-GitHub-Login: h7x4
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

I think the `listToStringFn` might be overkill since environment variables can't have multiple values by themselves, but there are enviroment variables that have multiple values separated by a char (e.g. `$PATH` separated by `:`). It makes sense to me to use the module system to merge these values using a list, where the module creator can choose which character the program tends to use to concatenate such values.
