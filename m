From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firecracker: 1.9.0 -> 1.9.1, build from source
Date: Wed, 06 Nov 2024 12:38:35 +0000
Message-ID: <352329.rc1830952043@nixpkgs.nixlore.dev>
In-Reply-To: <352329.patch.973542f89a32@nixpkgs.nixlore.dev>
References: <352329@nixpkgs.nixlore.dev> <352329.patch.973542f89a32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352329#discussion_r1830952043
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/firecracker/package.nix b/pkgs/by-name/fi/firecracker/package.nix
> @@ -1,59 +1,63 @@
> [...]
>    installPhase = ''
>      mkdir -p $out/bin
> -    install -D firecracker $out/bin/firecracker
> -    install -D jailer      $out/bin/jailer
> +    releaseDir="build/cargo_target/${stdenv.hostPlatform.rust.rustcTarget}/release"
> +    for bin in $(find $releaseDir -maxdepth 1 -type f -executable); do
> +      install -Dm555 -t $out/bin $bin
> +    done

runHook preInstall, runHook postInstall
