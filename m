From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-bg: init at unstable-2023-10-10
Date: Wed, 27 Dec 2023 20:58:00 +0000
Message-ID: <266687.rc1437250324@nixpkgs.nixlore.dev>
In-Reply-To: <266687.rc1436632462@nixpkgs.nixlore.dev>
References: <266687@nixpkgs.nixlore.dev> <266687.rc1436632462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266687#discussion_r1437250324
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-bg/package.nix b/pkgs/by-name/co/cosmic-bg/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    "--set"
> +    "bin-src"
> +    "target/${rust.lib.toRustTargetSpecShort stdenv.hostPlatform}/release/cosmic-bg"
> +  ];
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/cosmic-bg \
> +      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [wayland]}"

I'm not sure avoiding it is particularly useful here (it does a `dlopen` at runtime)

This program won't really suffer the downsides of wrapping, and all of the other libcosmic packages need wrapping anyway
