From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.p4-16-mode: fix build
Date: Sun, 18 Aug 2024 05:15:57 +0000
Message-ID: <335476.rc1720895609@nixpkgs.nixlore.dev>
In-Reply-To: <335476.rc1720891256@nixpkgs.nixlore.dev>
References: <335476@nixpkgs.nixlore.dev> <335476.rc1720891256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335476#discussion_r1720895609
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/nongnu-devel-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/nongnu-devel-packages.nix
> @@ -35,7 +35,23 @@ let
>  
>        super = imported;
>  
> -      overrides = { };
> +      overrides = {

Hmm, the complexity is due to `src` being an unpacked tarball.  I would say the core of this workaround is simple:

```console
cp --verbose $content_directory/p4-16-mode-pkg.el $content_directory/p4-pkg.el
```

> Should we dedup overrides between nongnu stable/devel?

I think we should and it is tracked in https://github.com/NixOS/nixpkgs/issues/269550.
