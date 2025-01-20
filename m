From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jsoncons: 0.176.0 -> 1.1.0
Date: Mon, 20 Jan 2025 13:41:27 +0000
Message-ID: <335293.rc1922423748@nixpkgs.nixlore.dev>
In-Reply-To: <335293.rc1922418772@nixpkgs.nixlore.dev>
References: <335293@nixpkgs.nixlore.dev> <335293.rc1922418772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335293#discussion_r1922423748
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/js/jsoncons/package.nix b/pkgs/by-name/js/jsoncons/package.nix
> @@ -2,23 +2,25 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-3NG9Jal3+BdcFeWAIq3eFoV+1ywUCsWafe/WNu2VJU8=";
>    };
>  
>    nativeBuildInputs = [ cmake ];
>  
> -  meta = with lib; {
> +  env.NIX_CFLAGS_COMPILE = "-std=c++20 -Wno-error=deprecated-declarations";

Why not `-Wno-error=deprecated-declarations`?
