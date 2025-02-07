From: "sekunho" <sekunho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqitchSqlite: init at 1.5.0
Date: Fri, 07 Feb 2025 05:03:39 +0000
Message-ID: <378734.rc1945958506@nixpkgs.nixlore.dev>
In-Reply-To: <378734.rc1943525818@nixpkgs.nixlore.dev>
References: <378734@nixpkgs.nixlore.dev> <378734.rc1943525818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378734#discussion_r1945958506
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

Not entirely sure why it was done like this but it seems deliberate so I just followed it. I can only find this PR: https://github.com/NixOS/nixpkgs/pull/6895, and the discussion might have taken place somewhere else.

CC @robinbb @lucabrunox
