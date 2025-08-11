From: "humemm" <humemm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] turborepo-remote-cache: init at 2.7.0
Date: Mon, 11 Aug 2025 18:54:53 +0000
Message-ID: <423686.rc2267704524@nixpkgs.nixlore.dev>
In-Reply-To: <423686.rc2252565275@nixpkgs.nixlore.dev>
References: <423686@nixpkgs.nixlore.dev> <423686.rc2252565275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423686#discussion_r2267704524
X-GitHub-Login: humemm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/turborepo-remote-cache/package.nix b/pkgs/by-name/tu/turborepo-remote-cache/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +  postPatch = ''
> +    # Replace build script to skip linting
> +    jq '.scripts.build = "tsc -p ./tsconfig.json"' package.json > package.json.tmp
> +    mv package.json.tmp package.json
> +
> +    # Remove prepare script since we don't need git hooks
> +    jq 'del(.scripts.prepare)' package.json > package.json.tmp
> +    mv package.json.tmp package.json

Thanks for the suggestion — I see how sponge would make the commands shorter. In this case though, I’d prefer to stick with the current jq > tmp && mv approach. It’s already safe, works with only jq (which we already depend on), and avoids adding moreutils as an extra build-time dependency just for sponge. In Nixpkgs we usually try to keep the dependency set minimal unless there’s a strong functional reason.
