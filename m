From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] formats: deprecate accidental `lib.types` aliases
Date: Tue, 10 Jun 2025 19:40:39 +0000
Message-ID: <415666.rc2138646016@nixpkgs.nixlore.dev>
In-Reply-To: <415666.patch.feef690b05cf@nixpkgs.nixlore.dev>
References: <415666@nixpkgs.nixlore.dev> <415666.patch.feef690b05cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415666#discussion_r2138646016
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -1,5 +1,46 @@
> [...]
> +    path
> +    str
> +    ;
> +
> +  # Attributes added accidentally in https://github.com/NixOS/nixpkgs/pull/335232 (2024-08-18)
> +  # Deprecated in https://github.com/NixOS/nixpkgs/pull/415666 (2025-06)
> +  aliases =
> +    lib.mapAttrs (name: lib.warn "`formats.${name}' is deprcated, use `lib.types.${name}' instead.")

```suggestion
    lib.mapAttrs (name: lib.warn "`formats.${name}` is deprecated; use `lib.types.${name}` instead.")
```
