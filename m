From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clamav: fix tests on sandboxed Darwin
Date: Sun, 29 Jun 2025 10:58:17 +0000
Message-ID: <418797.rc2173717783@nixpkgs.nixlore.dev>
In-Reply-To: <418797.patch.5e3aab16040a@nixpkgs.nixlore.dev>
References: <418797@nixpkgs.nixlore.dev> <418797.patch.5e3aab16040a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418797#discussion_r2173717783
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clamav/package.nix b/pkgs/by-name/cl/clamav/package.nix
> @@ -69,7 +68,9 @@ stdenv.mkDerivation rec {
>      "-DAPP_CONFIG_DIRECTORY=/etc/clamav"
>    ];
>  
> -  doCheck = true;
> +  # Seems to only fail on x86_64-darwin with sandboxing
> +  doCheck = !(stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64);
> +  __darwinAllowLocalNetworking = true;

On the backport, this also breaks on aarch64-darwin with sandbox.
