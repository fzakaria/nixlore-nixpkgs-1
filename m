From: "PhiliPdB" <PhiliPdB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jumpy: 0.8.0 -> 0.12.2
Date: Fri, 11 Jul 2025 18:50:00 +0000
Message-ID: <377607.rc2201538562@nixpkgs.nixlore.dev>
In-Reply-To: <377607.patch.d1daa51173cb@nixpkgs.nixlore.dev>
References: <377607@nixpkgs.nixlore.dev> <377607.patch.d1daa51173cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377607#discussion_r2201538562
X-GitHub-Login: PhiliPdB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ju/jumpy/package.nix b/pkgs/by-name/ju/jumpy/package.nix
> @@ -14,19 +15,26 @@
> [...]
> -    rev = "v${version}";
> -    sha256 = "sha256-ggePJH2kKJ17aOWRKUnLyolIdSzlc6Axf5Iw74iFfek=";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-g/CpSycTCM1i6O7Mir+3huabvr4EXghDApquEUNny8c=";
>    };
>  
> +  cargoPatches = [
> +    (fetchpatch2 {

Probably good to leave a TODO comment here noting that the patch should be removed next version update.
