From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lunacy: init at 9.4.2.5022
Date: Wed, 03 Jan 2024 14:18:25 +0000
Message-ID: <278108.rc1440504284@nixpkgs.nixlore.dev>
In-Reply-To: <278108.patch.e63e189658a3@nixpkgs.nixlore.dev>
References: <278108@nixpkgs.nixlore.dev> <278108.patch.e63e189658a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278108#discussion_r1440504284
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lunacy/package.nix b/pkgs/by-name/lu/lunacy/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +      --add-needed libSM.so.6 \
> +      --add-needed libX11.so.6 \
> +      --add-needed libXcursor.so.1 \
> +      "$out/lib/lunacy/Lunacy"
> +
> +    patchelf \
> +      --replace-needed liblttng-ust.so.0 liblttng-ust.so \
> +      $out/lib/lunacy/libcoreclrtraceptprovider.so

Could we explain perhaps in a comment why do we use `patchelf` and why `autoPatchelfHook` isn't doing things proper? If you prefer to use `patchelf` manually due to some justified reason, that's also OK, but use the `patchelf` package instead.
