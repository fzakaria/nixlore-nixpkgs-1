From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] code-cursor: use generic vscode package builder
Date: Wed, 11 Jun 2025 18:19:27 +0000
Message-ID: <413785.rc2140808727@nixpkgs.nixlore.dev>
In-Reply-To: <413785.rc2132504132@nixpkgs.nixlore.dev>
References: <413785@nixpkgs.nixlore.dev> <413785.rc2132504132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413785#discussion_r2140808727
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

re: the vscode version, is there a way to detect it from the unpacked sources? I'm thinking of the maintenance burden on upgrade. Autodetection lets us continue to use the upgrade script.
