From: "ruffsl" <ruffsl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordvpn: init at 5.2.0
Date: Mon, 21 Jul 2025 01:43:54 +0000
Message-ID: <406725.rc2218059338@nixpkgs.nixlore.dev>
In-Reply-To: <406725.rc2203459723@nixpkgs.nixlore.dev>
References: <406725@nixpkgs.nixlore.dev> <406725.rc2203459723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406725#discussion_r2218059338
X-GitHub-Login: ruffsl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nordvpn/package.nix b/pkgs/by-name/no/nordvpn/package.nix
> @@ -0,0 +1,170 @@
> [...]
> +        ];
> +
> +      });
> +    })
> +  ];
> +
> +  # libxml2 2.14.[0-4] breaks daemon
> +  libxml2' = libxml2.overrideAttrs (oldAttrs: {

@different-error , looks like the PR for the package variant has been merged. Perhaps best to build against that rather than vendoring a duplicate dependency that lacks the same CVE patch sets.
