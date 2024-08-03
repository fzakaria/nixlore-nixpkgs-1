From: "d-brasher" <d-brasher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] material-maker: init at 1.3
Date: Sat, 03 Aug 2024 16:32:44 +0000
Message-ID: <331491.rc1702822603@nixpkgs.nixlore.dev>
In-Reply-To: <331491.patch.2ff37bd463d4@nixpkgs.nixlore.dev>
References: <331491@nixpkgs.nixlore.dev> <331491.patch.2ff37bd463d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331491#discussion_r1702822603
X-GitHub-Login: d-brasher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/material-maker/package.nix b/pkgs/by-name/ma/material-maker/package.nix
> @@ -0,0 +1,159 @@
> [...]
> +    + lib.optionalString (builtins.elem "doc" finalAttrs.meta.outputsToInstall && stdenv.isLinux) ''
> +      ln -s $doc/share/doc $out/opt/doc
> +    ''
> +    +
> +      lib.optionalString (builtins.elem "examples" finalAttrs.meta.outputsToInstall && stdenv.isLinux)
> +        ''
> +          ln -s $examples $out/opt/examples
> +        ''

```suggestion
    + lib.optionalString (builtins.elem "examples" finalAttrs.meta.outputsToInstall && stdenv.isLinux) ''
      ln -s $examples $out/opt/examples
    ''
```

Nitpick to uniform style
