From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems: introduce toolchain, cc, and bintools attributes
Date: Sun, 29 Jun 2025 20:13:16 +0000
Message-ID: <365057.rc2173900743@nixpkgs.nixlore.dev>
In-Reply-To: <365057.patch.10ca9eac5035@nixpkgs.nixlore.dev>
References: <365057@nixpkgs.nixlore.dev> <365057.patch.10ca9eac5035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365057#discussion_r2173900743
X-GitHub-Login: emilazy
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

@reckenrode What do we want for Darwin here? I’m not sure what the balance of LLVM vs. `cctools` is currently.

Maybe it would be best to split this up into separate variables, but I’m not sure what the correct split would be.
