From: "stuebinm" <stuebinm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mollysocket: init at 1.3.0, nixos/mollysocket: init
Date: Thu, 28 Mar 2024 00:06:28 +0000
Message-ID: <278981.rc1542167962@nixpkgs.nixlore.dev>
In-Reply-To: <278981.patch.078994248a1e@nixpkgs.nixlore.dev>
References: <278981@nixpkgs.nixlore.dev> <278981.patch.078994248a1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278981#discussion_r1542167962
X-GitHub-Login: stuebinm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mollysocket.nix b/nixos/modules/services/misc/mollysocket.nix
> @@ -0,0 +1,133 @@
> [...]
> +      type = with types; nullOr path;
> +    };
> +
> +    logLevel = mkOption {
> +      default = "info";
> +      description = "Verbosity";
> +      example = "debug";
> +      type = types.enum [ "error" "info" "debug" ];

i really dislike this kind of type definition. Not only is it missing simple cases (log levels in rust also include `"warn"` `"off"` ...), but also the `env_logger` crate which `mollysocket` uses for logging [actually has its own syntax for what is allowed inside the `RUST_LOG` variable](https://docs.rs/env_logger/latest/env_logger/), so this needlessly hides configuration options.
