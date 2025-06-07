From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] code-cursor: use generic vscode package builder
Date: Sat, 07 Jun 2025 19:57:40 +0000
Message-ID: <413785.rc2134111449@nixpkgs.nixlore.dev>
In-Reply-To: <413785.rc2132504132@nixpkgs.nixlore.dev>
References: <413785@nixpkgs.nixlore.dev> <413785.rc2132504132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413785#discussion_r2134111449
X-GitHub-Login: sarahec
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

```sh
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/f2fzrq3g5d2sls18v14hl6m3ciahzkkm-Cursor-darwin-arm64.dmg
source root is Cursor.app
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
chmod: cannot access 'Contents/Resources/app/node_modules.asar.unpacked/@vscode/ripgrep/bin/rg': No such file or directory
```

You'll need to unpack the asar repo as well. 

*Please* get access to a mac for building and testing.
