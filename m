From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slint-lsp: modernize
Date: Mon, 21 Apr 2025 03:18:14 +0000
Message-ID: <400263.rc2051906947@nixpkgs.nixlore.dev>
In-Reply-To: <400263.rc2051722577@nixpkgs.nixlore.dev>
References: <400263@nixpkgs.nixlore.dev> <400263.rc2051722577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400263#discussion_r2051906947
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slint-lsp/package.nix b/pkgs/by-name/sl/slint-lsp/package.nix
> @@ -10,16 +10,9 @@
> [...]
> -  libiconv,
> -  OpenGL,
> +  versionCheckHook,
> +  nix-update-script,
>  }:
> -
>  let
>    rpathLibs =

People cannot override `rpathLibs` thus cannot easily override

```
  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
    patchelf --set-rpath ${lib.makeLibraryPath rpathLibs} $out/bin/slint-lsp
  '';
```

Putting it into the derivation and referencing with `finalAttrs` will make it possible to override.
