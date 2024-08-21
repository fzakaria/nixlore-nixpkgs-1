From: "juuyokka" <juuyokka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xcursor-pro: init at 2.0.2
Date: Wed, 21 Aug 2024 01:59:28 +0000
Message-ID: <335188.rc1724194172@nixpkgs.nixlore.dev>
In-Reply-To: <335188.rc1724137428@nixpkgs.nixlore.dev>
References: <335188@nixpkgs.nixlore.dev> <335188.rc1724137428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335188#discussion_r1724194172
X-GitHub-Login: juuyokka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xc/xcursor-pro/package.nix b/pkgs/by-name/xc/xcursor-pro/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +          Light = "sha256-irYZLu8E1VttcUXQ+7XfUKxKyT1MbesG/b03qRBubac=";
> +          Red = "sha256-NWkWHTMbC6/AD5P19d65F3sTqxD+5ZLmtsN/5ljFMAM=";
> +        }
> +        .${variant};
> +    }
> +  ) variants;
> +
> +  sourceRoot = ".";

This is probably why. Your package likely only produced a single directory in `unpackPhase`, thus `sourceRoot` was not required.

https://github.com/NixOS/nixpkgs/blob/fb3bf1dec8573d3dd17fab205ecb88fddadc53c0/doc/stdenv/stdenv.chapter.md?plain=1#L580
