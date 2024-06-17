From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotify-qt: move spotify-qt.app to applications
Date: Mon, 17 Jun 2024 06:13:55 +0000
Message-ID: <318930.rc1642229508@nixpkgs.nixlore.dev>
In-Reply-To: <318930.patch.435bd5829a60@nixpkgs.nixlore.dev>
References: <318930@nixpkgs.nixlore.dev> <318930.patch.435bd5829a60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318930#discussion_r1642229508
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/spotify-qt/default.nix b/pkgs/applications/audio/spotify-qt/default.nix
> @@ -26,12 +27,20 @@ mkDerivation rec {
>  
>     installFlags = [ "DESTDIR=$(out)" ];
>  
> +   postInstall = (
> +      if stdenv.isDarwin then ''

Please use `lib.optionalString`.
