From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gotify-server{,.ui}: modernize; remove Go reference
Date: Mon, 30 Jun 2025 14:34:22 +0000
Message-ID: <421071.rc2175228505@nixpkgs.nixlore.dev>
In-Reply-To: <421071.rc2174921911@nixpkgs.nixlore.dev>
References: <421071@nixpkgs.nixlore.dev> <421071.rc2174921911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421071#discussion_r2175228505
X-GitHub-Login: Moraxyc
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

```
nix derivation show -Lf. gotify-server.goModules | jq '.[].env.preConfigure'
```
But I think there’s nothing there — it seems empty.

Could you try running it again and check the difference between using `preBuild` and `preConfigure`?

preBuild: 
```
➜ nix why-depends --derivation .#gotify-server.goModules .#gotify-server.ui
/nix/store/zdky0yqqsfi4lzbn68wsfmmmiawgi9za-gotify-server-2.6.3-go-modules.drv
└───/nix/store/6whxv4115zpa01ybrwflszz5x0w5y2qr-gotify-ui-2.6.3.drv
```
preConfigure
```
➜ nix why-depends --derivation .#gotify-server.goModules .#gotify-server.ui
'git+file:///#gotify-server.goModules' does not depend on 'git+file:///#gotify-server.ui'
```
