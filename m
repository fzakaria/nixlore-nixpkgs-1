From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Initial RK3588 support in nixpkgs
Date: Tue, 12 Mar 2024 05:14:09 +0000
Message-ID: <292667.rc1520862707@nixpkgs.nixlore.dev>
In-Reply-To: <292667.rc1519961726@nixpkgs.nixlore.dev>
References: <292667@nixpkgs.nixlore.dev> <292667.rc1519961726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292667#discussion_r1520862707
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rk/rkbin/package.nix b/pkgs/by-name/rk/rkbin/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +let
> +  gitCommit = "a2a0b89b6c8c612dca5ed9ed8a68db8a07f68bc0";
> +  gitShort = builtins.substring 0 7 gitCommit;
> +in
> +
> +stdenv.mkDerivation {
> +  pname = "rkbin";
> +  version = "2024.02.22-${gitShort}";

It'd be unstable-2024-02-22 (dashes), or that as a suffix if theres a tag that makes any sense (didn't check).

See https://github.com/NixOS/nixpkgs/blob/6e72ac6e54d890e4e25116fece328f0b336c3416/pkgs/README.md?plain=1#L355 and the lines below.
