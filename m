From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-pijul: init
Date: Fri, 09 May 2025 14:31:05 +0000
Message-ID: <405600.rc2081812444@nixpkgs.nixlore.dev>
In-Reply-To: <405600.patch.38ccce56602d@nixpkgs.nixlore.dev>
References: <405600@nixpkgs.nixlore.dev> <405600.patch.38ccce56602d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405600#discussion_r2081812444
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchpijul/nix-prefetch-pijul b/pkgs/build-support/fetchpijul/nix-prefetch-pijul
> @@ -0,0 +1,143 @@
> [...]
> +	fi
> +fi
> +
> +json_escape() {
> +	printf '%s' "$1" | jq -Rs .
> +}
> +
> +cat <<EOF

This part section parses, but messier than I would want. I would be interested in some better ideas to template out the JSON output—specifically with the state/change fork in the output—but I can’t think of any that are not too hard to read + aren’t adding more dependencies + are POSIX-compliant. I would stack `echo`s again, but escaping all the quotation marks isn’t easy to follow.
