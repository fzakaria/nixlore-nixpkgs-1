From: "robinbb" <robinbb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqitchSqlite: init at 1.5.0
Date: Sun, 09 Feb 2025 07:18:23 +0000
Message-ID: <378734.rc1948025383@nixpkgs.nixlore.dev>
In-Reply-To: <378734.rc1943525818@nixpkgs.nixlore.dev>
References: <378734@nixpkgs.nixlore.dev> <378734.rc1943525818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378734#discussion_r1948025383
X-GitHub-Login: robinbb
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

I think the only reason to have created 'sqitchPg' was that since, at the time, only PostgreSQL was supported, it did not make sense to call it 'sqitch'.

Withholding PR approval, waiting for @sekunho to implement the additional feature of creating 'sqitchFull' is not fair, however, and risks delaying/blocking/wasting the value of this PR.
