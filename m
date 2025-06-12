From: "Zaczero" <Zaczero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] code-cursor: use generic vscode package builder
Date: Thu, 12 Jun 2025 05:21:27 +0000
Message-ID: <413785.rc2141737647@nixpkgs.nixlore.dev>
In-Reply-To: <413785.rc2132504132@nixpkgs.nixlore.dev>
References: <413785@nixpkgs.nixlore.dev> <413785.rc2132504132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413785#discussion_r2141737647
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/code-cursor/package.nix b/pkgs/by-name/co/code-cursor/package.nix
> @@ -73,115 +32,41 @@ let
> [...]
> -      cp -r bin $out/bin
> -      # mkdir -p $out/share/cursor
> -      # cp -ar ${appimageContents}/usr/share $out/
> +  src =
> +    if hostPlatform.isLinux then
> +      appimageTools.extract {
> +        inherit pname version;
> +        src = source;

> How are you testing this on linux?

In my configuration.nix, I import the package from the fork directory and then add it to my user packages. This also has the benefit of my being quickly able to run the latest code-cursor without waiting for upstream updates by doing them myself.

```
code-cursor' = pkgs.callPackage .../vscode/cursor.nix { };
```

> GitHub runners can provide a build environment

I think this is the best fallback option. Luckily, this package is popular enough that there are real people with Darwin machines to test it. The beauty of an open-source community.

> re: the vscode version, is there a way to detect it from the unpacked sources? I'm thinking of the maintenance burden on upgrade.

I don't know, but I also don't see it as a maintenance burden. The generic builder only has 1 version conditional that is quite loose. So far, Cursor has received about 2 base VSCode updates per year. Even if it's not up to date, it won't really matter. I have checked how Windsurf does that, and apparently they provide the VSCode version via the update API; Cursor does not.
