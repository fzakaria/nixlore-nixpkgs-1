From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teleport_15: init at 15.2.2, teleport_12: remove
Date: Sun, 17 Mar 2024 22:50:32 +0000
Message-ID: <285922.rc1527632848@nixpkgs.nixlore.dev>
In-Reply-To: <285922.patch.3b16464200ab@nixpkgs.nixlore.dev>
References: <285922@nixpkgs.nixlore.dev> <285922.patch.3b16464200ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285922#discussion_r1527632848
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/teleport/generic.nix b/pkgs/servers/teleport/generic.nix
> @@ -88,7 +108,15 @@ let
> [...]
> +      ${if lib.versionAtLeast version "15"
> +      then ''
> +        PATH=$PATH:$PWD/node_modules/.bin
> +        pushd web/packages/teleport
> +        wasm-pack build ./src/ironrdp --target web --mode no-install
> +        vite build
> +        popd
> +        ''

```suggestion
      ''
```
