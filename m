From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Blender darwin
Date: Wed, 01 May 2024 16:05:23 +0000
Message-ID: <307833.rc1586459940@nixpkgs.nixlore.dev>
In-Reply-To: <307833.rc1585962597@nixpkgs.nixlore.dev>
References: <307833@nixpkgs.nixlore.dev> <307833.rc1585962597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307833#discussion_r1586459940
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ss/sse2neon/package.nix b/pkgs/by-name/ss/sse2neon/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  dontInstall = true;
> +  # use postBuild instead of installPhase, because the build
> +  # in itself doesn't produce any ($out) output
> +  postBuild = ''
> +    mkdir -p $out/lib
> +    install -m444 sse2neon.h $out/lib/
> +  '';

yes. `sse2neon` does not produce any output in the `buildPhase` (It just compiles the tests. The library in itself is just the header file). With no `$out` nix will error out. Therefore `postBuild` makes sure, that there is an `$out`, before the install Phase starts.
