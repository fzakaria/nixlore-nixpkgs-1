From: "nzbr" <nzbr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xstow: 1.1.0 -> 1.1.1
Date: Fri, 08 Dec 2023 03:29:32 +0000
Message-ID: <272377.rc1419891208@nixpkgs.nixlore.dev>
In-Reply-To: <272377.rc1417191032@nixpkgs.nixlore.dev>
References: <272377@nixpkgs.nixlore.dev> <272377.rc1417191032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272377#discussion_r1419891208
X-GitHub-Login: nzbr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/xstow/default.nix b/pkgs/tools/misc/xstow/default.nix
> @@ -23,11 +32,11 @@ stdenv.mkDerivation rec {
> [...]
>    meta = with lib; {
> -    broken = stdenv.isDarwin;
>      description = "A replacement of GNU Stow written in C++";
> -    homepage = "https://xstow.sourceforge.net";
> +    homepage = "https://github.com/majorkingleo/xstow";
>      license = licenses.gpl2Only;
>      maintainers = with maintainers; [ nzbr ];
> +    broken = stdenv.isDarwin;

@thexyno just tested it on their mac. After the update it seems to build just fine on aarch64-darwin and x86_64-darwin (through rosetta2), so i removed the line altogether
