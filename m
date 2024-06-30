From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] drawpile: 2.1.20 -> 2.2.1, cleanup
Date: Sun, 30 Jun 2024 15:09:27 +0000
Message-ID: <306734.rc1660199395@nixpkgs.nixlore.dev>
In-Reply-To: <306734.rc1653660620@nixpkgs.nixlore.dev>
References: <306734@nixpkgs.nixlore.dev> <306734.rc1653660620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306734#discussion_r1660199395
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/drawpile/default.nix b/pkgs/applications/graphics/drawpile/default.nix
> @@ -57,54 +60,59 @@ let
> [...]
> -  };
> +  } // (
> +    if buildClient then
> +      { mainProgram = "drawpile"; }
> +    else if buildServer then
> +      { mainProgram = "drawpile-srv"; }
> +    else {}
> +  );

Nice! I flipped the unions to make it equivalent to my code (so drawpile has priority over drawpile-srv).
