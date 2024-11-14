From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos-option: cleanup and linting
Date: Thu, 14 Nov 2024 16:43:52 +0000
Message-ID: <355748.rc1842568932@nixpkgs.nixlore.dev>
In-Reply-To: <355748.patch.b7ea84f90078@nixpkgs.nixlore.dev>
References: <355748@nixpkgs.nixlore.dev> <355748.patch.b7ea84f90078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355748#discussion_r1842568932
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixos-option/src/libnix-copy-paste.cc b/pkgs/tools/nix/nixos-option/src/libnix-copy-paste.cc
> @@ -2,11 +2,13 @@
> [...]
>  #include "libnix-copy-paste.hh"
> -#include <nix/print.hh>                           // for Strings
> +#include <nix/print.hh>
> 
> +// NOLINTBEGIN
>  // From nix/src/nix/repl.cc
> -bool isVarName(const std::string_view & s)
> +auto isVarName(const std::string_view & s) -> bool

```suggestion
auto isVarName(std::string_view s) -> bool
```

span-like objects are meant to be used by-value. Otherwise it's a double indirection.
