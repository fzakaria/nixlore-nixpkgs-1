From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gotify-server{,.ui}: modernize; remove Go reference
Date: Mon, 30 Jun 2025 14:12:58 +0000
Message-ID: <421071.rc2175181857@nixpkgs.nixlore.dev>
In-Reply-To: <421071.rc2174921911@nixpkgs.nixlore.dev>
References: <421071@nixpkgs.nixlore.dev> <421071.rc2174921911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421071#discussion_r2175181857
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gotify-server/package.nix b/pkgs/by-name/go/gotify-server/package.nix
> @@ -28,20 +28,19 @@ buildGoModule (finalAttrs: {
>      sqlite
>    ];
>  
> -  ui = callPackage ./ui.nix { };
> +  ui = callPackage ./ui.nix { inherit (finalAttrs) src version; };
>  
>    preBuild = ''
> -    if [ -n "$ui" ] # to make the preBuild a no-op inside the goModules fixed-output derivation, where it would fail

Oh I see now. I checkout out the PR locally and ran:

```
nix build -Lf. gotify-server.goModules --rebuild
```

And noticed that the `ui` derivation is a dependency of the `goModules` fixed-output derivation - something which doesn't break now the FOD hash (when in the past it might have braked it). However, this dependency is still unnecessary IMO. Ideally it would have been possible to avoid this dependency in a slightly more declared manner, but I'm not sure if it is possible. See:

https://github.com/NixOS/nixpkgs/blob/9c7bbf0a96471de4d601e415050b1a52ea2ed040/pkgs/build-support/go/module.nix#L102-L110

https://github.com/NixOS/nixpkgs/blob/9c7bbf0a96471de4d601e415050b1a52ea2ed040/pkgs/build-support/go/module.nix#L131-L135

I tend to argue we should keep the bash `$ui` check as is.
