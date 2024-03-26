From: "Kropatz" <Kropatz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tetrio-desktop: 8.0.0 -> 9.0.0
Date: Tue, 26 Mar 2024 14:24:37 +0000
Message-ID: <296454.rc1539356100@nixpkgs.nixlore.dev>
In-Reply-To: <296454.rc1538885159@nixpkgs.nixlore.dev>
References: <296454@nixpkgs.nixlore.dev> <296454.rc1538885159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296454#discussion_r1539356100
X-GitHub-Login: Kropatz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tetrio-desktop/package.nix b/pkgs/by-name/te/tetrio-desktop/package.nix
> @@ -15,19 +15,24 @@
>  , gtk3
>  , libpulseaudio
>  , systemd
> -, callPackage
> -, withTetrioPlus ? false
> -, tetrio-plus ? callPackage ./tetrio-plus.nix { }
> +, withTetrioPlus ? false # For backwards compatibility. At the time of writing, the latest released tetrio plus version is not compatible with tetrio desktop.
> +, tetrio-plus ? throw "tetrio-plus is not supported on version 9"

I don't get it why though? It would break the configs of everyone who has `withTetrioPlus` set. Why not leave it as a dummy parameter that does nothing for the time being? When tetrio plus is working again, they all get it back automatically.
