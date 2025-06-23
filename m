From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/searx: use envsubst instead of sed for reading environment variables
Date: Mon, 23 Jun 2025 12:14:01 +0000
Message-ID: <419149.rc2161478336@nixpkgs.nixlore.dev>
In-Reply-To: <419149.patch.ca88da9ce3d7@nixpkgs.nixlore.dev>
References: <419149@nixpkgs.nixlore.dev> <419149.patch.ca88da9ce3d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419149#discussion_r2161478336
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

Did you check this new syntax won't clash with other semantics in the configuration file?
I chose `@varname@` specifically because it's not something commonly in use.

Anyway, this is breaking change, so it needs a release note.
