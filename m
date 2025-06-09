From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] geminicommit: 0.4.0 -> 0.4.1, fix mainProgram
Date: Mon, 09 Jun 2025 14:41:25 +0000
Message-ID: <415239.rc2135855304@nixpkgs.nixlore.dev>
In-Reply-To: <415239.rc2135827273@nixpkgs.nixlore.dev>
References: <415239@nixpkgs.nixlore.dev> <415239.rc2135827273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415239#discussion_r2135855304
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/geminicommit/package.nix b/pkgs/by-name/ge/geminicommit/package.nix
> @@ -26,9 +27,18 @@ buildGoModule (finalAttrs: {
> [...]
> +    # Here we link the old name (which is also the `go build` default name)
> +    # for backward compatibility:
> +    ''
> +      mv $out/bin/${goDefaultCmd} $out/bin/${cmd}
> +      ln -s $out/bin/${cmd} $out/bin/${goDefaultCmd}
> +    ''
> +    + lib.optionalString (with stdenv; buildPlatform.canExecute hostPlatform) ''
> +      # `gmc` requires write permissions to $HOME for its `config.toml`

> I can also add completions for the old command if needed.

Ah actually this is not possible... The golang cobra generated completion script only works with the new command `gmc` as is configured here:
- https://github.com/tfkhdyt/geminicommit/commit/2fc8feb2e69611bc0cfb5469cc940a459f282bc0#diff-ab967ab1a2f3a1b769106eeb7bfe892ef0e81d1d27811fa15be08e6749feee1fR38

So, no completion for `geminicommit`, then?
