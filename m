From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdl3: init at 3.1.8
Date: Sun, 03 Nov 2024 10:35:54 +0000
Message-ID: <326699.rc1826950867@nixpkgs.nixlore.dev>
In-Reply-To: <326699.patch.f8db37f3a1bb@nixpkgs.nixlore.dev>
References: <326699@nixpkgs.nixlore.dev> <326699.patch.f8db37f3a1bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326699#discussion_r1826950867
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sdl3/package.nix b/pkgs/by-name/sd/sdl3/package.nix
> @@ -0,0 +1,183 @@
> [...]
> +
> +  meta = {
> +    description = "Cross-platform development library (Preview version)";
> +    homepage = "https://libsdl.org";
> +    license = lib.licenses.zlib;
> +    maintainers = with lib.maintainers; [ getchoo ];
> +    pkgConfigModules = [ "sdl3" ];
> +  };

`meta.platforms` is needed, `stdenv.mkDerivation` doesn't default this to anything meaningful like the `rustPlatform.buildRustPackage`: https://github.com/NixOS/nixpkgs/blob/06d251bedc53d1591f0ce796cc86c56a5e48323a/pkgs/README.md#new-packages

```suggestion
    platforms = lib.platforms.unix;
  };
```
