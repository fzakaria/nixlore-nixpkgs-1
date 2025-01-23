From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] screen: 4.9.1 -> 5.0.0
Date: Thu, 23 Jan 2025 15:35:01 +0000
Message-ID: <375953.rc1927185847@nixpkgs.nixlore.dev>
In-Reply-To: <375953.patch.d0ae116eafef@nixpkgs.nixlore.dev>
References: <375953@nixpkgs.nixlore.dev> <375953.patch.d0ae116eafef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375953#discussion_r1927185847
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/screen/default.nix b/pkgs/tools/misc/screen/default.nix
> @@ -26,6 +26,9 @@ stdenv.mkDerivation rec {
>      "--enable-rxvt_osc"
>    ];
>  
> +  # We need _GNU_SOURCE so that mallocmock_reset() is defined: https://savannah.gnu.org/bugs/?66416
> +  NIX_CFLAGS_COMPILE = "-D_GNU_SOURCE=1 -Wno-int-conversion -Wno-incompatible-pointer-types";

This doesn't require to disable tests, which is a bit nicer.
