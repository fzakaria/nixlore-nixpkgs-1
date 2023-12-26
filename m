From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-bg: init at unstable-2023-10-10
Date: Tue, 26 Dec 2023 22:26:58 +0000
Message-ID: <266687.rc1436632462@nixpkgs.nixlore.dev>
In-Reply-To: <266687.patch.f29149f56377@nixpkgs.nixlore.dev>
References: <266687@nixpkgs.nixlore.dev> <266687.patch.f29149f56377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266687#discussion_r1436632462
X-GitHub-Login: SuperSandro2000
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

Can we avoid using LD_LIBRARY_PATH here?
