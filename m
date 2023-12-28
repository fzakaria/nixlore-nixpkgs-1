From: "pschmitt" <pschmitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] obs-studio: 29.1.3 -> 30.0.2
Date: Thu, 28 Dec 2023 19:50:57 +0000
Message-ID: <275544.rc1437855706@nixpkgs.nixlore.dev>
In-Reply-To: <275544.rc1437839498@nixpkgs.nixlore.dev>
References: <275544@nixpkgs.nixlore.dev> <275544.rc1437839498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275544#discussion_r1437855706
X-GitHub-Login: pschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/plugins/obs-replay-source.nix b/pkgs/applications/video/obs-studio/plugins/obs-replay-source.nix
> @@ -18,6 +18,9 @@ stdenv.mkDerivation (finalAttrs: {
>      sha256 = "sha256-MzugH6r/jY5Kg7GIR8/o1BN36FenBzMnqrPUceJmbPs=";
>    };
>  
> +  # obs development headers depend on uthash but they are not in the output
> +  env.NIX_CFLAGS_COMPILE = "-I${obs-studio.src}/deps/uthash";

https://github.com/NixOS/nixpkgs/pull/277396
