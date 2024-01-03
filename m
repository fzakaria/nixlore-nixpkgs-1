From: "CobaltCause" <CobaltCause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] obs-studio: 29.1.3 -> 30.0.2
Date: Wed, 03 Jan 2024 00:33:07 +0000
Message-ID: <275544.rc1439979521@nixpkgs.nixlore.dev>
In-Reply-To: <275544.rc1437839498@nixpkgs.nixlore.dev>
References: <275544@nixpkgs.nixlore.dev> <275544.rc1437839498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275544#discussion_r1439979521
X-GitHub-Login: CobaltCause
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

Thanks for pointing this out; I just rebased and dropped the commit that made the changes that are no longer necessary and it indeed builds on my machine.
