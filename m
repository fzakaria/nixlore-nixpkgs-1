From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs: make sure native compilation output dir is in $out
Date: Mon, 16 Sep 2024 17:34:49 +0000
Message-ID: <342212.rc1761580692@nixpkgs.nixlore.dev>
In-Reply-To: <342212.patch.13e80707b2e8@nixpkgs.nixlore.dev>
References: <342212@nixpkgs.nixlore.dev> <342212.patch.13e80707b2e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342212#discussion_r1761580692
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/build-support/generic.nix b/pkgs/applications/editors/emacs/build-support/generic.nix
> @@ -90,6 +90,7 @@ libBuildHelper.extendMkDerivation' stdenv.mkDerivation (finalAttrs:
>        | xargs --verbose -0 -I {} -n 1 -P $NIX_BUILD_CORES sh -c \
>            "emacs \
>               --batch \
> +             --eval '(setq native-comp-eln-load-path (cdr native-comp-eln-load-path))' \

To be clear, the alternative method is adding the following lines to `mkHome`, which is worse than the current implementation.

```bash
mkdir -p $HOME/.emacs.d/eln-cache
chmod a-w $HOME/.emacs.d/eln-cache
```
