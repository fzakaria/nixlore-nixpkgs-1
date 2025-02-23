From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ace-of-penguins: fix build & modernize
Date: Sun, 23 Feb 2025 11:39:12 +0000
Message-ID: <384293.rc1966751635@nixpkgs.nixlore.dev>
In-Reply-To: <384293.patch.0c5a1032173c@nixpkgs.nixlore.dev>
References: <384293@nixpkgs.nixlore.dev> <384293.patch.0c5a1032173c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384293#discussion_r1966751635
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/ace-of-penguins/package.nix b/pkgs/by-name/ac/ace-of-penguins/package.nix
> @@ -38,7 +46,7 @@ stdenv.mkDerivation rec {
>    desktopItems =
>      let
>        generateItem = gameName: {
> -        name = "${pname}-${gameName}";
> +        name = "${finalAttrs.pname}-${gameName}";

```suggestion
        name = "ace-of-penguins-${gameName}";
```
It's usually better to hardcode pname unless you're doing some generic package builder
