From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs: make sure native compilation output dir is in $out
Date: Tue, 17 Sep 2024 01:31:14 +0000
Message-ID: <342212.rc1762154736@nixpkgs.nixlore.dev>
In-Reply-To: <342212.rc1761580692@nixpkgs.nixlore.dev>
References: <342212@nixpkgs.nixlore.dev> <342212.rc1761580692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342212#discussion_r1762154736
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/build-support/generic.nix b/pkgs/applications/editors/emacs/build-support/generic.nix
> @@ -90,6 +90,7 @@ libBuildHelper.extendMkDerivation' stdenv.mkDerivation (finalAttrs:
>        | xargs --verbose -0 -I {} -n 1 -P $NIX_BUILD_CORES sh -c \
>            "emacs \
>               --batch \
> +             --eval '(setq native-comp-eln-load-path (cdr native-comp-eln-load-path))' \

It basically deletes the head of `native-comp-eln-load-path`.
Fine.
