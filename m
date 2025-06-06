From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] code-cursor: use generic vscode package builder
Date: Fri, 06 Jun 2025 16:31:50 +0000
Message-ID: <413785.rc2132504132@nixpkgs.nixlore.dev>
In-Reply-To: <413785.patch.5cfcf8915266@nixpkgs.nixlore.dev>
References: <413785@nixpkgs.nixlore.dev> <413785.patch.5cfcf8915266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413785#discussion_r2132504132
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

You need to test on Darwin as well. At the moment, this just doesn't build:
```sh
unpacking source archive /nix/store/f2fzrq3g5d2sls18v14hl6m3ciahzkkm-Cursor-darwin-arm64.dmg
do not know how to unpack source archive /nix/store/f2fzrq3g5d2sls18v14hl6m3ciahzkkm-Cursor-darwin-arm64.dmg
error: builder for '/nix/store/wykkg96bg07105f1dwacwr2xcpl9q3vw-cursor-1.0.0.drv' failed with exit code 1;
       last 3 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/f2fzrq3g5d2sls18v14hl6m3ciahzkkm-Cursor-darwin-arm64.dmg
       > do not know how to unpack source archive /nix/store/f2fzrq3g5d2sls18v14hl6m3ciahzkkm-Cursor-darwin-arm64.dmg
       For full logs, run:
         nix log /nix/store/wykkg96bg07105f1dwacwr2xcpl9q3vw-cursor-1.0.0.drv
```
