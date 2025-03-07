From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: fix darwin build
Date: Fri, 07 Mar 2025 20:05:00 +0000
Message-ID: <387998.rc1985624374@nixpkgs.nixlore.dev>
In-Reply-To: <387998.patch.b232b6fa10ad@nixpkgs.nixlore.dev>
References: <387998@nixpkgs.nixlore.dev> <387998.patch.b232b6fa10ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387998#discussion_r1985624374
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tailscale/package.nix b/pkgs/by-name/ta/tailscale/package.nix
> @@ -51,10 +53,14 @@ buildGoModule {
> [...]
> +  nativeBuildInputs =
> +    [
> +      makeWrapper
> +      installShellFiles
> +    ]
> +    ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +      unixtools.netstat
> +    ];

this should be for `nativeCheckInputs`
