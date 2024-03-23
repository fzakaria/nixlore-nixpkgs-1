From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mediasynclite: init at 0.4.2
Date: Sat, 23 Mar 2024 22:08:18 +0000
Message-ID: <294716.rc1536699502@nixpkgs.nixlore.dev>
In-Reply-To: <294716.rc1530301330@nixpkgs.nixlore.dev>
References: <294716@nixpkgs.nixlore.dev> <294716.rc1530301330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294716#discussion_r1536699502
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mediasynclite/package.nix b/pkgs/by-name/me/mediasynclite/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +   jansson
> +   wrapGAppsHook
> +  ];
> +
> +  makeFlags = [ "PREFIX=$(out)" ];
> +
> +  prePatch = ''
> +    substituteAllInPlace ./src/ibmsl.c

But in such case you need `--subst-var out`
