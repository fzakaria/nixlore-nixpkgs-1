From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos-option: cleanup and linting
Date: Thu, 14 Nov 2024 16:33:46 +0000
Message-ID: <355748.rc1842552130@nixpkgs.nixlore.dev>
In-Reply-To: <355748.patch.7a8407e477f5@nixpkgs.nixlore.dev>
References: <355748@nixpkgs.nixlore.dev> <355748.patch.7a8407e477f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355748#discussion_r1842552130
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixos-option/src/nixos-option.cc b/pkgs/tools/nix/nixos-option/src/nixos-option.cc
> @@ -40,8 +54,8 @@ struct Context
>          : state(state), autoArgs(autoArgs), optionsRoot(optionsRoot), configRoot(configRoot),
>            underscoreType(state.symbols.create("_type"))
>      {}
> -    EvalState & state;
> -    Bindings & autoArgs;
> +    EvalState & state; // NOLINT(cppcoreguidelines-avoid-const-or-ref-data-members)
> +    Bindings & autoArgs; // NOLINT(cppcoreguidelines-avoid-const-or-ref-data-members)

I think we can disable this globally. `cppcoreguidelines` generally have too many noisy checks. If we want this class to be assignable then `std::reference_wrapper` will do fine.
