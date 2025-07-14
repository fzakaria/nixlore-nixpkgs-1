From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foxglove-studio: init at 2.37.0
Date: Mon, 14 Jul 2025 13:05:54 +0000
Message-ID: <417985.rc2204902225@nixpkgs.nixlore.dev>
In-Reply-To: <417985.patch.6f6eb93373d1@nixpkgs.nixlore.dev>
References: <417985@nixpkgs.nixlore.dev> <417985.patch.6f6eb93373d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417985#discussion_r2204902225
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/foxglove-studio/package.nix b/pkgs/by-name/fo/foxglove-studio/package.nix
> @@ -0,0 +1,100 @@
> [...]
> +
> +  preFixup = ''
> +    patchelf --add-needed libGL.so.1 \
> +      --add-rpath ${
> +        lib.makeLibraryPath [
> +          libGL
> +        ]
> +      } $out/opt/Foxglove/foxglove-studio

```suggestion
    patchelf --add-needed libGL.so.1 $out/opt/Foxglove/foxglove-studio
```

is enough here, `autoPatchelfHook` does the rest in the `fixupPhase`.
