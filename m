From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Initial RK3588 support in nixpkgs
Date: Tue, 05 Mar 2024 11:01:55 +0000
Message-ID: <292667.rc1512635392@nixpkgs.nixlore.dev>
In-Reply-To: <292667.patch.cf38d08863cf@nixpkgs.nixlore.dev>
References: <292667@nixpkgs.nixlore.dev> <292667.patch.cf38d08863cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292667#discussion_r1512635392
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rk/rkbin/package.nix b/pkgs/by-name/rk/rkbin/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +, fetchFromGitHub
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "rkbin";
> +  version = "2023.07.26-${gitShort}";
> +
> +  gitCommit = "b4558da0860ca48bf1a571dd33ccba580b9abe23";

Can you move these two into an outer let binding, so they're not bleeding as env vars into the build itself? Or do these need to be set in the build? If so, a comment on top would be good.
