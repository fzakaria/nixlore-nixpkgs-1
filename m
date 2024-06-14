From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wstunnel: 9.6.2 -> 9.7.0
Date: Fri, 14 Jun 2024 17:00:35 +0000
Message-ID: <319516.rc1640121296@nixpkgs.nixlore.dev>
In-Reply-To: <319516.rc1640111795@nixpkgs.nixlore.dev>
References: <319516@nixpkgs.nixlore.dev> <319516.rc1640111795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319516#discussion_r1640121296
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wstunnel.nix b/nixos/modules/services/networking/wstunnel.nix
> @@ -1,123 +1,159 @@
> [...]
>          Passed to --log-lvl
>  
>          Control the log verbosity. i.e: TRACE, DEBUG, INFO, WARN, ERROR, OFF
>          For more details, checkout [EnvFilter](https://docs.rs/tracing-subscriber/latest/tracing_subscriber/filter/struct.EnvFilter.html#example-syntax)
>        '';
> -      type = types.nullOr types.str;
> +      type = lib.types.nullOr (lib.types.enum [
> +        "TRACE"

Hmm, good point, I can revert that part
