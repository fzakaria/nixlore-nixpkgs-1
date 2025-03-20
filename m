From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hexio: 1.0-RC1 -> 1.1, remove python2
Date: Thu, 20 Mar 2025 18:04:14 +0000
Message-ID: <389883.rc2006187157@nixpkgs.nixlore.dev>
In-Reply-To: <389883.rc2006164406@nixpkgs.nixlore.dev>
References: <389883@nixpkgs.nixlore.dev> <389883.rc2006164406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389883#discussion_r2006187157
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/hexio/package.nix b/pkgs/by-name/he/hexio/package.nix
> @@ -1,32 +1,37 @@
> [...]
>    pcsclite,
>    pth,
> -  python2,
> +  python3,
>  }:
> -
> +let
> +  wrappedPython = python3.pkgs.wrapPython.override {

Replaced by `python3Packages.wrapPython`
