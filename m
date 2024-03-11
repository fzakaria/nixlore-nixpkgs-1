From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Initial RK3588 support in nixpkgs
Date: Mon, 11 Mar 2024 15:54:31 +0000
Message-ID: <292667.rc1519962754@nixpkgs.nixlore.dev>
In-Reply-To: <292667.patch.cf38d08863cf@nixpkgs.nixlore.dev>
References: <292667@nixpkgs.nixlore.dev> <292667.patch.cf38d08863cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292667#discussion_r1519962754
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rk/rkbin/package.nix b/pkgs/by-name/rk/rkbin/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +stdenv.mkDerivation {
> +  pname = "rkbin";
> +  version = "2024.02.22-${gitShort}";
> +
> +  src = fetchFromGitHub {
> +    owner = "rockchip-linux";
> +    repo = "rkbin";
> +    rev = "${gitCommit}";

If you do the `unstable-…` version string above, you can probably just inline the rev string here.
