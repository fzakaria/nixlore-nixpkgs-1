From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib.warn: Use or behave like builtins.warn
Date: Fri, 12 Jul 2024 09:09:45 +0000
Message-ID: <306481.rc1675559760@nixpkgs.nixlore.dev>
In-Reply-To: <306481.patch.bc556c56864a@nixpkgs.nixlore.dev>
References: <306481@nixpkgs.nixlore.dev> <306481.patch.bc556c56864a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306481#discussion_r1675559760
X-GitHub-Login: Aleksanaa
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
> +          then builtins.trace "[1;31mevaluation warning: ${msg}[0m" (abort "NIX_ABORT_ON_WARN=true; warnings are treated as unrecoverable errors.")
> +          else builtins.trace "[1;31mevaluation warning: ${msg}[0m" v

```suggestion
          else builtins.trace "[1;35mevaluation warning: ${msg}[0m" v
```

To keep the color the same? But I don’t know why. It seems that Nix doesn’t like the escape sequence in the middle of the output string? So the following msg cannot be output in the default color.
