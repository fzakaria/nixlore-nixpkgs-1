From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwarden: 2023.9.0 -> 2023.9.3
Date: Sun, 22 Oct 2023 20:06:36 +0000
Message-ID: <262797.rc1367962536@nixpkgs.nixlore.dev>
In-Reply-To: <262797.patch.339810532895@nixpkgs.nixlore.dev>
References: <262797@nixpkgs.nixlore.dev> <262797.patch.339810532895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262797#discussion_r1367962536
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/bitwarden/default.nix b/pkgs/tools/security/bitwarden/default.nix
> @@ -141,18 +144,19 @@ in buildNpmPackage' rec {
> [...]
>        cp "$icon" "$dir"/${icon}.png
>      done
>      popd
> +
> +    runHook postInstall
>    '';
>  
> +  desktopItems = [ desktopItem ];

we could inline desktopItem but that's a nit, feel free to merge it without this
