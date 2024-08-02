From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] turbo: 1.13.2 -> 2.0.11; modernize; adopt
Date: Fri, 02 Aug 2024 07:43:34 +0000
Message-ID: <328295.rc1701438358@nixpkgs.nixlore.dev>
In-Reply-To: <328295.rc1694603905@nixpkgs.nixlore.dev>
References: <328295@nixpkgs.nixlore.dev> <328295.rc1694603905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328295#discussion_r1701438358
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/turbo-unwrapped/package.nix b/pkgs/by-name/tu/turbo-unwrapped/package.nix
> @@ -0,0 +1,100 @@
> [...]
> +  env = {
> +    # nightly features are used
> +    RUSTC_BOOTSTRAP = 1;
> +  };
> +
> +  passthru = {
> +    # TODO: The repo's releases.atom doesn't seem to have any stable releases? This breaks updating for now :/
> +    # updateScript = nix-update-script { };

Not really, but it'd be nice in the future -- as it allows for the use of things like `./maintainers/scripts/update.nix`
