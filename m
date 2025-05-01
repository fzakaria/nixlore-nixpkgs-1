From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libation: 11.5.5 -> 12.3.1
Date: Thu, 01 May 2025 15:57:15 +0000
Message-ID: <402709.rc2070446003@nixpkgs.nixlore.dev>
In-Reply-To: <402709.patch.441ea5a9f427@nixpkgs.nixlore.dev>
References: <402709@nixpkgs.nixlore.dev> <402709.patch.441ea5a9f427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402709#discussion_r2070446003
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libation/package.nix b/pkgs/by-name/li/libation/package.nix
> @@ -45,6 +46,9 @@ buildDotnetModule rec {
>    runtimeDeps = [
>      # For Avalonia UI
>      glew
> +    xorg.libXrandr
> +    xorg.libXi
> +    xorg.libXcursor

Just another thing:
`xorg.foo` is, via the magic of `callPackage`, already available via just `foo`. 
Did you use `xorg.*` on purpose, for explicitness' sake?
