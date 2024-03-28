From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] darwin.stdenv: improvements and overrideSDK rewrite
Date: Thu, 28 Mar 2024 22:27:03 +0000
Message-ID: <287609.rc1543794543@nixpkgs.nixlore.dev>
In-Reply-To: <287609.rc1537895043@nixpkgs.nixlore.dev>
References: <287609@nixpkgs.nixlore.dev> <287609.rc1537895043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287609#discussion_r1543794543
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

I see what you mean now. Yeah, that’s a problem. The original iterated over the source paths, but I dropped that to avoid having to pass them as a file and parse them back out. The same reasoning is what motivated me to try to use sed to do the replacements. I’ll look into a solution for both.
