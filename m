From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] code-cursor: use generic vscode package builder
Date: Tue, 10 Jun 2025 16:52:57 +0000
Message-ID: <413785.rc2138368303@nixpkgs.nixlore.dev>
In-Reply-To: <413785.rc2132504132@nixpkgs.nixlore.dev>
References: <413785@nixpkgs.nixlore.dev> <413785.rc2132504132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413785#discussion_r2138368303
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

@Zaczero this fixes the build on Darwin. Thank you.

How are you testing this on linux?
