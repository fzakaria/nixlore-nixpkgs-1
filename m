From: "sekunho" <sekunho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqitchSqlite: init at 1.5.0
Date: Sun, 09 Feb 2025 11:34:12 +0000
Message-ID: <378734.rc1948069601@nixpkgs.nixlore.dev>
In-Reply-To: <378734.rc1943525818@nixpkgs.nixlore.dev>
References: <378734@nixpkgs.nixlore.dev> <378734.rc1943525818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378734#discussion_r1948069601
X-GitHub-Login: sekunho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11104,6 +11104,10 @@ with pkgs;
>      postgresqlSupport = true;
>    }).overrideAttrs { pname = "sqitch-pg"; };
>  
> +  sqitchSqlite = (callPackage ../development/tools/misc/sqitch {
> +    sqliteSupport = true;
> +  }).overrideAttrs { pname = "sqitch-sqlite"; };

I see! Thank you @robinbb.

`sqitch` has a total of 9 targets (https://sqitch.org/download/), and `nixpkgs` does not contain all 9 of the necessary perl packages to implement it in its entirety. Perhaps we could stick with the current approach for now until it's possible to implement a full `sqitch` package?
