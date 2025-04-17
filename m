From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lutris: migrate to the new meson build system
Date: Thu, 17 Apr 2025 09:03:11 +0000
Message-ID: <399190.rc2048546750@nixpkgs.nixlore.dev>
In-Reply-To: <399190.patch.44cdbd3481f8@nixpkgs.nixlore.dev>
References: <399190@nixpkgs.nixlore.dev> <399190.patch.44cdbd3481f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399190#discussion_r2048546750
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/lutris/default.nix b/pkgs/applications/misc/lutris/default.nix
> @@ -128,18 +144,16 @@ buildPythonApplication rec {
> [...]
> +  buildPhase = ''
> +    ninja -C build
> +  '';
>  
> -    runHook postCheck
> +  installPhase = ''
> +    ninja -C build install
>    '';

Doesn't work if you just don't write these lines? `meson` has setupHook.
