From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gotify-server{,.ui}: modernize; remove Go reference
Date: Mon, 30 Jun 2025 14:16:50 +0000
Message-ID: <421071.rc2175189653@nixpkgs.nixlore.dev>
In-Reply-To: <421071.rc2174921911@nixpkgs.nixlore.dev>
References: <421071@nixpkgs.nixlore.dev> <421071.rc2174921911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421071#discussion_r2175189653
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

Note also that:

```
nix derivation show -Lf. gotify-server.goModules | jq '.[].env.ui'
```

returns `null` because the `go/module.nix` file doesn't inherit it (of course it doesn't), however:

```
nix derivation show -Lf. gotify-server.goModules | jq '.[].env.preBuild'
```

Naturally does depends on the `ui` derivation.
