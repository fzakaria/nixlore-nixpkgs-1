From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems: introduce toolchain, cc, and bintools attributes
Date: Mon, 30 Jun 2025 10:53:20 +0000
Message-ID: <365057.rc2174792257@nixpkgs.nixlore.dev>
In-Reply-To: <365057.rc2173900743@nixpkgs.nixlore.dev>
References: <365057@nixpkgs.nixlore.dev> <365057.rc2173900743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365057#discussion_r2174792257
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -83,6 +83,48 @@ let
> [...]
> +            "zig"
> +          else
> +            # TODO: don't imply GCC when nothing else is specified.
> +            # Return null once we allow these attributes to be changed.
> +            "gcc";
> +
> +        bintools =
> +          if final.useLLVM || final.useArocc || final.useZig || final.isDarwin then "llvm" else "gnu";

Darwin’s bintools is almost all LLVM except for the following: `ranlib`, `otool`, `install_name_tool`, and `ld`. I’m currently testing a change to use `ranlib` from LLVM, so it might only be the last three for 25.11.

I’d really like to change the linker to `ld64` to match what Darwin is actually using. Technically, cctools has another linker, but it’s _old_ and not used anymore.
