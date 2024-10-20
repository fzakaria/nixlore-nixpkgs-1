From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ovito: 3.7.11 -> 3.11.0
Date: Sun, 20 Oct 2024 15:43:48 +0000
Message-ID: <349801.rc1807875507@nixpkgs.nixlore.dev>
In-Reply-To: <349801.patch.ca733c424fd5@nixpkgs.nixlore.dev>
References: <349801@nixpkgs.nixlore.dev> <349801.patch.ca733c424fd5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349801#discussion_r1807875507
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/ovito/default.nix b/pkgs/applications/graphics/ovito/default.nix
> @@ -48,16 +55,42 @@ mkDerivation rec {
> [...]
> +    qtwayland
>    ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
>      VideoDecodeAcceleration
>    ];
>  
> +  # manually create a desktop file
> +  desktopItems = [ (makeDesktopItem {
> +        name = "ovito";

weird indentation
