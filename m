From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib.warn: Use or behave like builtins.warn
Date: Tue, 04 Jun 2024 09:22:29 +0000
Message-ID: <306481.rc1625668417@nixpkgs.nixlore.dev>
In-Reply-To: <306481.patch.bc556c56864a@nixpkgs.nixlore.dev>
References: <306481@nixpkgs.nixlore.dev> <306481.patch.bc556c56864a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306481#discussion_r1625668417
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/trivial.nix b/lib/trivial.nix
> @@ -698,9 +701,18 @@ in {
> [...]
> +      in
> +        # Do not eta reduce v, so that we have the same strictness as `builtins.warn`.
> +        msg: v:
> +          # `builtins.warn` requires a string message, so we enforce that in our implementation, so that callers aren't accidentally incompatible with newer Nix versions.
> +          assert isString msg;
> +          if mustAbort
> +          then builtins.trace "[1;31mwarning: ${msg}[0m" (abort "NIX_ABORT_ON_WARN=true; warnings are treated as unrecoverable errors.")
> +          else builtins.trace "[1;31mwarning: ${msg}[0m" v

```suggestion
          then builtins.trace "[1;31mevaluation warning: ${msg}[0m" (abort "NIX_ABORT_ON_WARN=true; warnings are treated as unrecoverable errors.")
          else builtins.trace "[1;31mevaluation warning: ${msg}[0m" v
```

compare https://github.com/NixOS/nix/pull/10592/files#diff-b3d97fa793934fc7b5faf1ae5e03c8db9fa28cdc4e0a61c47a08785e26805361R243-R244

Not sure about the unprintable character in the suggestion. Maybe it breaks the output, so consider applying this by hand.
