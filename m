From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lunacy: init at 9.4.2.5022
Date: Wed, 03 Jan 2024 14:20:03 +0000
Message-ID: <278108.rc1440506003@nixpkgs.nixlore.dev>
In-Reply-To: <278108.patch.e63e189658a3@nixpkgs.nixlore.dev>
References: <278108@nixpkgs.nixlore.dev> <278108.patch.e63e189658a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278108#discussion_r1440506003
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lunacy/package.nix b/pkgs/by-name/lu/lunacy/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +  '';
> +
> +  postFixup = ''
> +    makeWrapper $out/lib/lunacy/Lunacy $out/bin/${finalAttrs.pname} \
> +      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [
> +        icu
> +        openssl
> +      ]}

I'm not very experienced with `patchelf`, but I wonder, could it be possible to use it as well for these libraries?
