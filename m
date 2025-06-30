From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems: introduce toolchain, cc, and bintools attributes
Date: Mon, 30 Jun 2025 10:54:26 +0000
Message-ID: <365057.rc2174794068@nixpkgs.nixlore.dev>
In-Reply-To: <365057.rc2173900743@nixpkgs.nixlore.dev>
References: <365057@nixpkgs.nixlore.dev> <365057.rc2173900743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365057#discussion_r2174794068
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

(In short, I think `llvm` is right for Darwin for `bintools` here.)
