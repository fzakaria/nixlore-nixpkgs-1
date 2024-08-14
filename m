From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustPlatform: improve composability when the other builder defines a phase
Date: Wed, 14 Aug 2024 17:08:30 +0000
Message-ID: <334476.rc1717284614@nixpkgs.nixlore.dev>
In-Reply-To: <334476.rc1716165543@nixpkgs.nixlore.dev>
References: <334476@nixpkgs.nixlore.dev> <334476.rc1716165543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334476#discussion_r1717284614
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lspce/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lspce/package.nix
> @@ -1,34 +1,116 @@
> [...]
> +    runHook preInstall
> +
> +    archive="$NIX_BUILD_TOP/packages/$ename-$melpaVersion.el"
> +    if [ ! -f "$archive" ]; then
> +        archive="$NIX_BUILD_TOP/packages/$ename-$melpaVersion.tar"
> +    fi
> +
> +    echo "add the dynamic module to the package tarball because it is needed for compilation"

I slightly prefer logging this info because it is a bit "unusual".

> logging functionality

You mean things like `nixInfoLog`, right?  It is very weird that those functions are not used outside of `pkgs/stdenv/generic/setup.sh`.
