From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sword: fix crossbuild
Date: Fri, 25 Oct 2024 21:31:37 +0000
Message-ID: <350817.rc1817391759@nixpkgs.nixlore.dev>
In-Reply-To: <350817.rc1815566418@nixpkgs.nixlore.dev>
References: <350817@nixpkgs.nixlore.dev> <350817.rc1815566418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350817#discussion_r1817391759
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/sword/package.nix b/pkgs/by-name/sw/sword/package.nix
> @@ -17,12 +21,28 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -  ];
> +  nativeBuildInputs =
> +    [
> +      pkg-config
> +    ]
> +    ++ (lib.optionals stdenv.hostPlatform.isWindows [
> +      autoreconfHook # The Windows patch modifies autotools files
> +      (curl.override { pslSupport = false; }).dev # Provides curl-config

> Works for git [git/git@`fd37853`/configure.ac#L565](https://github.com/git/git/blob/fd3785337beb285ed7fd67ce6fc3d3bed2097b40/configure.ac#L565)
> 
> https://github.com/NixOS/nixpkgs/blob/a378c720993acbe2dc771f96a6ca271d82eb2a04/pkgs/applications/version-management/git/default.nix#L102
> 
> I know, no one wants to touch autotools.

Yeah, setting it in that way doesn't work. But setting env.CURL_CONFIG does work, so I'm going to go with that option.
