From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/searx: use envsubst instead of sed for reading environment variables
Date: Sat, 05 Jul 2025 10:16:12 +0000
Message-ID: <419149.rc2187056320@nixpkgs.nixlore.dev>
In-Reply-To: <419149.rc2161478336@nixpkgs.nixlore.dev>
References: <419149@nixpkgs.nixlore.dev> <419149.rc2161478336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419149#discussion_r2187056320
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/searx.nix b/nixos/modules/services/networking/searx.nix
> @@ -105,7 +104,7 @@ in
>            the default configuration. It's also possible to refer to
>            environment variables
>            (defined in [](#opt-services.searx.environmentFile))
> -          using the syntax `@VARIABLE_NAME@`.
> +          using the syntax `$\{VARIABLE_NAME}`.

The default configuration seems.. fine. There will be some false positives due to the [comments](https://github.com/searxng/searxng/blob/master/searx/settings.yml#L2), but that should be harmless. `$` is also used for regular expressions, but since it matches the end of a string, it should never be followed by a letter.

It may mess with tokens or passwords that contains `$`. Maybe we should use `-no-empty`?
