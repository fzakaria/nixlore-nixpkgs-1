From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixVersions.nix_2_26: init at 2.26.1
Date: Tue, 28 Jan 2025 09:21:23 +0000
Message-ID: <375856.rc1931799678@nixpkgs.nixlore.dev>
In-Reply-To: <375856.rc1930525386@nixpkgs.nixlore.dev>
References: <375856@nixpkgs.nixlore.dev> <375856.rc1930525386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375856#discussion_r1931799678
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/2_26/dependencies.nix b/pkgs/tools/package-management/nix/2_26/dependencies.nix
> @@ -0,0 +1,201 @@
> [...]
> +        "--with-container"
> +        "--with-context"
> +        "--with-coroutine"
> +      ];
> +    }).overrideAttrs
> +      (old: {
> +        # Need to remove `--with-*` to use `--with-libraries=...`
> +        buildPhase = lib.replaceStrings [ "--without-python" ] [ "" ] old.buildPhase;

I've switched it to the default `boost` package for now.
