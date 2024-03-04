From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lunacy: init at 9.4.2.5022
Date: Mon, 04 Mar 2024 22:15:02 +0000
Message-ID: <278108.rc1511867722@nixpkgs.nixlore.dev>
In-Reply-To: <278108.patch.e63e189658a3@nixpkgs.nixlore.dev>
References: <278108@nixpkgs.nixlore.dev> <278108.patch.e63e189658a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278108#discussion_r1511867722
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lunacy/package.nix b/pkgs/by-name/lu/lunacy/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +  postFixup = ''
> +    mkdir $out/bin
> +
> +    # Fixes runtime error regarding missing libSkiaSharp.so (which is in the same directory as the binary).
> +    makeWrapper "$out/lib/lunacy/Lunacy" "$out/bin/${finalAttrs.pname}" \
> +      --prefix LD_LIBRARY_PATH : "$out/lib/lunacy"
> +  '';
> +

```suggestion
```
