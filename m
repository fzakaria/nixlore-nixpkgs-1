From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixpkgs-manual: init
Date: Fri, 31 May 2024 08:33:38 +0000
Message-ID: <311459.rc1621968803@nixpkgs.nixlore.dev>
In-Reply-To: <311459.patch.b5dc82844f7d@nixpkgs.nixlore.dev>
References: <311459@nixpkgs.nixlore.dev> <311459.patch.b5dc82844f7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311459#discussion_r1621968803
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/default.nix b/doc/default.nix
> @@ -1,176 +1,5 @@
> [...]
> -      urlsFile = ./manpage-urls.json;
> -    };
> -}
> +{
> +  pkgs ? (import ./.. { }),
> +  nixpkgs ? { },
> +}:
> +pkgs.nixpkgs-manual.override { inherit nixpkgs; }

I highly appreciate this change. For no reason the manual was not a pkg itself before. :)
