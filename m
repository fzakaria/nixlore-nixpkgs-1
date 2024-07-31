From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] emacs: teach elisp builders the finalAttrs pattern
Date: Wed, 31 Jul 2024 06:34:21 +0000
Message-ID: <330589.rc1697973941@nixpkgs.nixlore.dev>
In-Reply-To: <330589.patch.bdd773414192@nixpkgs.nixlore.dev>
References: <330589@nixpkgs.nixlore.dev> <330589.patch.bdd773414192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330589#discussion_r1697973941
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/build-support/melpa.nix b/pkgs/applications/editors/emacs/build-support/melpa.nix
> @@ -62,17 +64,17 @@ in
> [...]
>  , ...
>  }@args:
>  
> -genericBuild ({
> +{
>  
>    elpa2nix = ./elpa2nix.el;
>    melpa2nix = ./melpa2nix.el;

Should these two respect the value passed to `melpaBuild`?  I decide to ignore those values because I consider them as implementation detail of this build helper.

```nix
melpaBuild {
  elpa2nix = ./some-custom-file.el
  ...
}
```

The same question applies to `packageBuild`, `melpaVersion`

Any thoughts? @AndersonTorres 

related: https://github.com/NixOS/nixpkgs/pull/330589#discussion_r1697791893
