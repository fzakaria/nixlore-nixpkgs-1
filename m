From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lunacy: init at 9.4.2.5022
Date: Fri, 19 Jan 2024 01:01:51 +0000
Message-ID: <278108.rc1458161907@nixpkgs.nixlore.dev>
In-Reply-To: <278108.rc1440504284@nixpkgs.nixlore.dev>
References: <278108@nixpkgs.nixlore.dev> <278108.rc1440504284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278108#discussion_r1458161907
X-GitHub-Login: ghost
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

the patchelf of `$out/lib/lunacy/libcoreclrtraceptprovider.so` is need or else autopatchelf errors out with:
```
error: auto-patchelf could not satisfy dependency liblttng-ust.so.0 wanted by /nix/store/5kwswim4wpijv1pv9r93vsya98mzrcga-lunacy-9.3.3/lib/lunacy/libcoreclrtraceptprovider.so
```
