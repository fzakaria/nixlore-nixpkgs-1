From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] delineate: init at 0.1.0
Date: Wed, 05 Feb 2025 19:30:11 +0000
Message-ID: <378882.rc1943556016@nixpkgs.nixlore.dev>
In-Reply-To: <378882.rc1943522235@nixpkgs.nixlore.dev>
References: <378882@nixpkgs.nixlore.dev> <378882.rc1943522235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378882#discussion_r1943556016
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/delineate/package.nix b/pkgs/by-name/de/delineate/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +    rustPlatform.cargoSetupHook
> +    wrapGAppsHook4
> +  ];
> +
> +  buildInputs = [
> +    appstream
> +    cargo
> +    cmake

I misunderstood `nativeBuildInputs` - I thought that merely prevented hooks from running, which I do not want to run for `cmake` - that's why added it here.
I guess I'll add `dontUseCmakeConfigure = true;`
