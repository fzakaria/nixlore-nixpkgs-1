From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: pull upstream flake changes
Date: Sat, 17 Feb 2024 13:09:12 +0000
Message-ID: <289513.rc1493334990@nixpkgs.nixlore.dev>
In-Reply-To: <289513.patch.03173009d5d5@nixpkgs.nixlore.dev>
References: <289513@nixpkgs.nixlore.dev> <289513.patch.03173009d5d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289513#discussion_r1493334990
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
> @@ -15,19 +15,59 @@
> [...]
> +  darwinBuildInputs =
> +    with darwin.apple_sdk.frameworks;
> +    [
> +      Accelerate
> +      CoreVideo
> +      CoreGraphics
> +    ]
> +    ++ optionals useMetalKit [ MetalKit ];

`metalSupport`, ofborg complains
