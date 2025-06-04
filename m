From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minizincide: add desktop file
Date: Wed, 04 Jun 2025 11:49:12 +0000
Message-ID: <413875.rc2126408963@nixpkgs.nixlore.dev>
In-Reply-To: <413875.patch.5356518e99f8@nixpkgs.nixlore.dev>
References: <413875@nixpkgs.nixlore.dev> <413875.patch.5356518e99f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413875#discussion_r2126408963
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/minizinc/ide.nix b/pkgs/development/tools/minizinc/ide.nix
> @@ -37,6 +38,21 @@ stdenv.mkDerivation rec {
>      qtwebsockets
>    ];
>  
> +  desktopItem = makeDesktopItem {
> +    name = pname;
> +    desktopName = "MiniZincIDE";
> +    icon = pname;

Its a anti-pattern to reuse `pname`
```suggestion
    name = "minizinc";
    desktopName = "MiniZincIDE";
    icon = "minizinc";
```
