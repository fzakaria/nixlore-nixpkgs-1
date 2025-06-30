From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sharkey: init at 2025.4.3
Date: Mon, 30 Jun 2025 17:45:12 +0000
Message-ID: <411635.rc2175593084@nixpkgs.nixlore.dev>
In-Reply-To: <411635.patch.01971a632323@nixpkgs.nixlore.dev>
References: <411635@nixpkgs.nixlore.dev> <411635.patch.01971a632323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411635#discussion_r2175593084
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/sharkey/package.nix b/pkgs/by-name/sh/sharkey/package.nix
> @@ -0,0 +1,161 @@
> [...]
> +    # remove packageManager line from package.json; tries to download a different pnpm version into $HOME otherwise
> +    sed -i -e '9d' $out/sharkey/package.json
> +
> +    runHook postFixup
> +  '';
> +
> +  meta = with lib; {
> +    description = "🌎 A Sharkish microblogging platform 🚀";

The guidelines for the description say "no indefinite article upfront": https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes

Now, technically there is that emoji before that. I guess the rule still applies, though. Also this makes me wonder whether we should really include those emojis. I see they are copied from upstream, but that doesn't sell it for me. Will anyone *search* for those on search.nixos.org? I doubt that. They could be perceived as "subjective language", which the guidelines ask to avoid.

Thus: `description = "Sharkish microblogging platform";`.
