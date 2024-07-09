From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-hglib: 2.6.2 -> 2.6.2-unstable-2024-06-17
Date: Tue, 09 Jul 2024 16:05:19 +0000
Message-ID: <325681.rc1670799191@nixpkgs.nixlore.dev>
In-Reply-To: <325681.rc1670385251@nixpkgs.nixlore.dev>
References: <325681@nixpkgs.nixlore.dev> <325681.rc1670385251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325681#discussion_r1670799191
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-hglib/default.nix b/pkgs/development/python-modules/python-hglib/default.nix
> @@ -1,24 +1,28 @@
> [...]
>    mercurial,
> -  nose,
>  }:
>  
>  buildPythonPackage rec {
>    pname = "python-hglib";
> -  version = "2.6.2";
> +  version = "2.6.2+nixpkgs.1";

I could not find the consensus (e.g. documentation or issues) on how to report _package revision_ but it seems like keep the version as is.

https://github.com/NixOS/nixpkgs/blob/39fb5bf8103700d85643a9733fb4156804a59196/pkgs/development/python-modules/tubes/default.nix#L13


So in this case, ~remove temporary versioning~ update using `lib.take 3 (lib.versions.splitVersion version)`? Not sure.
