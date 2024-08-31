From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.cask: use melpaBuild
Date: Sat, 31 Aug 2024 09:17:17 +0000
Message-ID: <338010.rc1739644903@nixpkgs.nixlore.dev>
In-Reply-To: <338010.patch.eb93347a3b01@nixpkgs.nixlore.dev>
References: <338010@nixpkgs.nixlore.dev> <338010.patch.eb93347a3b01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338010#discussion_r1739644903
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/cask/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/cask/package.nix
> @@ -1,30 +1,48 @@
> [...]
>    };
>  
> -  doCheck = true;
> +  patches = [
> +    substituteAll {
> +      source = ./0000-cask-clidir.diff;
> +      CASK_CLIDIR = "$out/share/emacs/site-lisp/elpa/cask-${version}";
> +    }

Presumably, `replaceVars` is better: https://github.com/NixOS/nixpkgs/pull/301350

To actually substitute `$out`, we have to do so during build.  For example, adding the following to `postInstall`:

```bash
substituteInPlace $sourceRoot/bin/cask --replace-fail \
  @cask_clidir@ $out/share/emacs/site-lisp/elpa/*-*
```

And replace this `substituteAll` with just the patch itself.
