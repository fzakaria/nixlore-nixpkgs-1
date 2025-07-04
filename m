From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages: remove --replace in some non-trivial cases
Date: Fri, 04 Jul 2025 14:21:00 +0000
Message-ID: <422428.rc2185490753@nixpkgs.nixlore.dev>
In-Reply-To: <422428.patch.9769782205c1@nixpkgs.nixlore.dev>
References: <422428@nixpkgs.nixlore.dev> <422428.patch.9769782205c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422428#discussion_r2185490753
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pywatchman/default.nix b/pkgs/development/python-modules/pywatchman/default.nix
> @@ -2,22 +2,26 @@
> [...]
> +  build-system = [ setuptools ];
> +
>    postPatch = ''
> -    substituteInPlace pywatchman/__init__.py \
> -      --replace "'watchman'" "'${watchman}/bin/watchman'"
> +    substituteInPlace pywatchman/__init__.py --replace-fail \
> +      'os.environ.get("WATCHMAN_BINARY", "watchman")' \
> +      'os.environ.get("WATCHMAN_BINARY", "${lib.getExe watchman}")' \

The original patch didn't work because the quotes have been changed to double quotes.

In also expanded the patch to not accidentally replace anything we don't want
