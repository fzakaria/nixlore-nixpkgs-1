From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] darwin.stdenv: improvements and overrideSDK rewrite
Date: Mon, 25 Mar 2024 20:02:14 +0000
Message-ID: <287609.rc1538166171@nixpkgs.nixlore.dev>
In-Reply-To: <287609.rc1538066516@nixpkgs.nixlore.dev>
References: <287609@nixpkgs.nixlore.dev> <287609.rc1538066516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287609#discussion_r1538166171
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/override-sdk.nix b/pkgs/stdenv/darwin/override-sdk.nix
> @@ -0,0 +1,412 @@
> [...]
> +        replacement = replacePropagatedPackages newPackages pkg;
> +        outPath = builtins.unsafeDiscardStringContext pkg;
> +      in
> +      if pkg == null || newPackages ? ${outPath} then
> +        newPackages
> +      else
> +        newPackages // { ${outPath} = replacement; }
> +    ) baseMapping input;

That’s … interesting. I wonder how this is even working or if it’s working. It’s working on the input’s direct dependencies, which is almost certainly wrong. Hmm.
