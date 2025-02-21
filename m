From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imager: init at 4.4-01
Date: Fri, 21 Feb 2025 11:15:04 +0000
Message-ID: <367248.rc1965310688@nixpkgs.nixlore.dev>
In-Reply-To: <367248.rc1963909651@nixpkgs.nixlore.dev>
References: <367248@nixpkgs.nixlore.dev> <367248.rc1963909651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367248#discussion_r1965310688
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/imager/package.nix b/pkgs/by-name/im/imager/package.nix
> @@ -0,0 +1,111 @@
> [...]
> +    ncurses
> +  ];
> +
> +  patches =
> +    [
> +      ./python-ldflags.patch
> +    ]
> +    ++ lib.optionals stdenv.hostPlatform.isDarwin ([

I don't understand. Why updates from linux machines would break the patches? Making the patches unconditional is not trivial because the upstream build system is non trivial, unfortunately.
