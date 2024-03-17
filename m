From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/72] Minimal set of changes to get FreeBSD stdenv building again
Date: Sun, 17 Mar 2024 13:30:07 +0000
Message-ID: <296581.rc1527513262@nixpkgs.nixlore.dev>
In-Reply-To: <296581.rc1527507119@nixpkgs.nixlore.dev>
References: <296581@nixpkgs.nixlore.dev> <296581.rc1527507119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296581#discussion_r1527513262
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/coreutils/default.nix b/pkgs/tools/misc/coreutils/default.nix
> @@ -16,7 +16,8 @@
>  , minimal ? true
>  , withOpenssl ? !minimal, openssl
>  , withPrefix ? false
> -, singleBinary ? "symlinks" # you can also pass "shebangs" or false
> +, singleBinary ? if stdenv.isFreeBSD then false else "symlinks" # you can also pass "shebangs" or false
> +, withAutoreconf ? true,

Don't we need to disable this on stdenv bootstrapping at least? I don't think our bootstrapping tarball has enough dependencies to have this.
