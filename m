From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] icloudpd: 1.24.0 -> 1.24.3
Date: Tue, 05 Nov 2024 19:05:31 +0000
Message-ID: <353782.rc1829870505@nixpkgs.nixlore.dev>
In-Reply-To: <353782.rc1829828898@nixpkgs.nixlore.dev>
References: <353782@nixpkgs.nixlore.dev> <353782.rc1829828898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353782#discussion_r1829870505
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ic/icloudpd/package.nix b/pkgs/by-name/ic/icloudpd/package.nix
> @@ -72,8 +72,11 @@ python3Packages.buildPythonApplication rec {
>  
>    preBuild = ''
>      substituteInPlace pyproject.toml \
> -      --replace "setuptools==69.0.2" "setuptools" \
> -      --replace "wheel==0.42.0" "wheel"
> +      --replace-fail "setuptools==69.0.2" "setuptools" \

afaik it doesn't work well with the build system components, or at least in the other python packages I maintain, I've never made it work with `setuptools`.
