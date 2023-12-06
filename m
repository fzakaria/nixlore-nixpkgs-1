From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treecat: init at 1.0.2-unstable-2023-11-28
Date: Wed, 06 Dec 2023 21:14:27 +0000
Message-ID: <271013.rc1417985046@nixpkgs.nixlore.dev>
In-Reply-To: <271013.rc1416544079@nixpkgs.nixlore.dev>
References: <271013@nixpkgs.nixlore.dev> <271013.rc1416544079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271013#discussion_r1417985046
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/treecat/package.nix b/pkgs/by-name/tr/treecat/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +
> +  preBuild = ''
> +    HARECACHE="$(mktemp -d)"
> +    export HARECACHE
> +    export PREFIX="${builtins.placeholder "out"}"
> +  '';
> +
> +  # Until #269767 is merged, we cannot make use of treecat's build framework: haredo.

Added `haredo` to `nativeBuildInputs`: now there's no need for overwriting the build, check and install phases. Thanks for the merge!
