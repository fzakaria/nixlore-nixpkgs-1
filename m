From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] darwin.stdenv: improvements and overrideSDK rewrite
Date: Mon, 25 Mar 2024 20:06:00 +0000
Message-ID: <287609.rc1538169999@nixpkgs.nixlore.dev>
In-Reply-To: <287609.rc1537895043@nixpkgs.nixlore.dev>
References: <287609@nixpkgs.nixlore.dev> <287609.rc1537895043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287609#discussion_r1538169999
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/override-sdk.nix b/pkgs/stdenv/darwin/override-sdk.nix
> @@ -0,0 +1,412 @@
> [...]
> +    name: env:
> +    pkgsHostTarget.runCommand name env (
> +      # Map over the outputs in the package being replace to make sure the proxy is
> +      # a fully functional replacement. This is like `symlinkJoin` except for
> +      # outputs and the contents of `nix-support`, which will be customized.
> +      ''
> +        for outputName in $outputs; do
> +          mkdir -p "''${!outputName}"

If I don’t create the output, won’t the build fail?
