From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixfmt-tree: refactor impl to use `treefmt.withConfig`
Date: Fri, 28 Mar 2025 20:58:18 +0000
Message-ID: <391319.rc2019369847@nixpkgs.nixlore.dev>
In-Reply-To: <391319.rc2019240448@nixpkgs.nixlore.dev>
References: <391319@nixpkgs.nixlore.dev> <391319.rc2019240448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391319#discussion_r2019369847
X-GitHub-Login: MattSturgeon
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

Looking at the docs, I believe the default is currently "warn".

I assume "info" is also visible at the default log level, but is probably formatted less obnoxiously than warnings?
