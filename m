From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/top-level/stage.nix: move most nixpkgs sets to variants
Date: Sun, 27 Apr 2025 08:03:06 +0000
Message-ID: <400351.rc2062519013@nixpkgs.nixlore.dev>
In-Reply-To: <400351.patch.14386224a137@nixpkgs.nixlore.dev>
References: <400351@nixpkgs.nixlore.dev> <400351.patch.14386224a137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400351#discussion_r2062519013
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
> @@ -137,6 +137,17 @@ let
> [...]
> +    allowVariants = mkOption {
> +      type = types.bool;
> +      default = true;
> +      description = ''
> +        Whether to expose the nixpkgs variants.
> +
> +        Variants are instances of the current nixpkgs instance with different stdenvs or other applied options.
> +        This allows for using different toolchains, libc's, or global build changes across nixpkgs.

```suggestion
        This allows for using different toolchains, libcs, or global build changes across nixpkgs.
```

And maybe it would be good to explain why you'd want to enable/disable this?
