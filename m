From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotify-qt: move spotify-qt.app to applications
Date: Mon, 17 Jun 2024 19:37:18 +0000
Message-ID: <318930.rc1643347215@nixpkgs.nixlore.dev>
In-Reply-To: <318930.rc1643346452@nixpkgs.nixlore.dev>
References: <318930@nixpkgs.nixlore.dev> <318930.rc1643346452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318930#discussion_r1643347215
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/spotify-qt/default.nix b/pkgs/applications/audio/spotify-qt/default.nix
> @@ -26,12 +27,18 @@ mkDerivation rec {
>  
>     installFlags = [ "DESTDIR=$(out)" ];
>  
> +   postInstall = lib.optionalString stdenvNoCC.isDarwin ''
> +   mkdir $out/Applications
> +   mv $out/bin/spotify-qt.app $out/Applications
> +   ln $out/Applications/spotify-qt.app/Contents/MacOS/spotify-qt $out/bin/spotify-qt
> +   '';

also, it's a good habit to use `mkdir -p $out/Applications`
