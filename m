From: "Zaczero" <Zaczero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] code-cursor: use generic vscode package builder
Date: Sat, 07 Jun 2025 11:41:52 +0000
Message-ID: <413785.rc2133770108@nixpkgs.nixlore.dev>
In-Reply-To: <413785.rc2132504132@nixpkgs.nixlore.dev>
References: <413785@nixpkgs.nixlore.dev> <413785.rc2132504132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413785#discussion_r2133770108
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

I have pushed an update that should hopefully fix the Darwin build. I looked around at how this build was achieved previously, as well as compared it with other packages having similar situations. It seems like the key is to add the **undmg** hook and fix sourceRoot to be **Cursor.app**. I have run **undmg** locally and compared the unpacked archive to the one with VSCode, and they look identical, so the existing generic build should be able to work with it. The generic builder is cautious enough not to invalidate the signature.

https://github.com/NixOS/nixpkgs/compare/9ce43ffa60b3356b2b3458359baa1861f46d786e..994a8c0869e6b815149eebad32f2e6c1b1f4ada3
