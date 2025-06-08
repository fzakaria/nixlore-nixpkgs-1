From: "Zaczero" <Zaczero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] code-cursor: use generic vscode package builder
Date: Sun, 08 Jun 2025 09:20:14 +0000
Message-ID: <413785.rc2134562953@nixpkgs.nixlore.dev>
In-Reply-To: <413785.rc2132504132@nixpkgs.nixlore.dev>
References: <413785@nixpkgs.nixlore.dev> <413785.rc2132504132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413785#discussion_r2134562953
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

I have specified **vscodeVersion** that guides the generic builder on how to work with the unpacked code. This affects this conditional that caused the ripgrep patch failure:

```
vscodeRipgrep =
  if stdenv.hostPlatform.isDarwin then
    if lib.versionAtLeast vscodeVersion "1.94.0" then
      "Contents/Resources/app/node_modules/@vscode/ripgrep/bin/rg"
    else
      "Contents/Resources/app/node_modules.asar.unpacked/@vscode/ripgrep/bin/rg"
  else
    "resources/app/node_modules/@vscode/ripgrep/bin/rg";
```

https://github.com/NixOS/nixpkgs/compare/994a8c0869e6b815149eebad32f2e6c1b1f4ada3..8f156e3a5c4df23218c2ebffd9e4ba8735a4e0e7
