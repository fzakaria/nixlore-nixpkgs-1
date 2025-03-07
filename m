From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shen-sbcl: 3.0.3 -> 39.1
Date: Fri, 07 Mar 2025 14:12:11 +0000
Message-ID: <380807.rc1985125831@nixpkgs.nixlore.dev>
In-Reply-To: <380807.rc1958290853@nixpkgs.nixlore.dev>
References: <380807@nixpkgs.nixlore.dev> <380807.rc1958290853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380807#discussion_r1985125831
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shen-sbcl/package.nix b/pkgs/by-name/sh/shen-sbcl/package.nix
> @@ -1,43 +1,36 @@
> [...]
> -  version = "3.0.3";
> -
> -  src = fetchurl {
> -    url = "https://github.com/Shen-Language/shen-cl/releases/download/v${version}/shen-cl-v${version}-sources.tar.gz";
> -    sha256 = "0mc10jlrxqi337m6ngwbr547zi4qgk69g1flz5dsddjy5x41j0yz";
> -  };
> -
> +  version = "0-${kernel-version}";

This would be the first package in nixpkgs that follows this format based on `rg "version = \"0-[A-Za-tv-z]"` so it could break some things. The [guideline](https://github.com/NixOS/nixpkgs/blame/7a5c9e3fa99025c13f833cbd70ce0ed933f4ea05/pkgs/README.md#L356) was added in https://github.com/NixOS/nixpkgs/pull/280312 however the interpretation here doesn't seem to be used in practice; version numbers or `0-unstable-YYYY-MM-DD` are preferred wherever possible.
