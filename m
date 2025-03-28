From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixfmt-tree: refactor impl to use `treefmt.withConfig`
Date: Fri, 28 Mar 2025 19:39:59 +0000
Message-ID: <391319.rc2019240448@nixpkgs.nixlore.dev>
In-Reply-To: <391319.patch.a1bf64c7a50c@nixpkgs.nixlore.dev>
References: <391319@nixpkgs.nixlore.dev> <391319.patch.a1bf64c7a50c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391319#discussion_r2019240448
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixfmt-tree/package.nix b/pkgs/by-name/ni/nixfmt-tree/package.nix
> @@ -1,45 +1,63 @@
> [...]
> +    settings = [
> +      # Default settings
> +      {
> +        _file = ./package.nix;
> +
> +        # Log level for files treefmt won't format
> +        # The default is warn, which would be too annoying for people who just care about Nix
> +        on-unmatched = lib.mkOptionDefault "info";

Not your fault, but hasn't this changed in recent versions of treefmt? https://github.com/numtide/treefmt/issues/496
