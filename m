From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bombsquad: init at 1.7.33
Date: Sat, 02 Mar 2024 13:29:31 +0000
Message-ID: <292694.rc1509966627@nixpkgs.nixlore.dev>
In-Reply-To: <292694.patch.c0fe0d98b9d7@nixpkgs.nixlore.dev>
References: <292694@nixpkgs.nixlore.dev> <292694.patch.c0fe0d98b9d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292694#discussion_r1509966627
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bombsquad/package.nix b/pkgs/by-name/bo/bombsquad/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +    cp -r ba_data $out/ba_data
> +    cp ${finalAttrs.pname} $out/bin/${finalAttrs.pname}
> +    runHook postInstall
> +  '';
> +
> +  postFixup = ''
> +    patchelf \
> +      --set-rpath ${ lib.makeLibraryPath runtimeDependencies } \

```suggestion
      --set-rpath ${lib.makeLibraryPath runtimeDependencies} \
```
