From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustPlatform: improve composability when the other builder defines a phase
Date: Wed, 14 Aug 2024 22:58:51 +0000
Message-ID: <334476.rc1717641276@nixpkgs.nixlore.dev>
In-Reply-To: <334476.rc1716165543@nixpkgs.nixlore.dev>
References: <334476@nixpkgs.nixlore.dev> <334476.rc1716165543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334476#discussion_r1717641276
X-GitHub-Login: AndersonTorres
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

They were merged into Staging a week ago: https://github.com/NixOS/nixpkgs/pull/331560

And were injected on Master yesterday: https://github.com/NixOS/nixpkgs/pull/332764
