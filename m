From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpExtensions.relay: 0.7.0 -> 0.10.0
Date: Thu, 30 Jan 2025 21:39:47 +0000
Message-ID: <378124.rc1936331672@nixpkgs.nixlore.dev>
In-Reply-To: <378124.patch.e9a9422e5124@nixpkgs.nixlore.dev>
References: <378124@nixpkgs.nixlore.dev> <378124.patch.e9a9422e5124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378124#discussion_r1936331672
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/relay/default.nix b/pkgs/development/php-packages/relay/default.nix
> @@ -79,16 +74,19 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    installPhase =
>      ''
>        runHook preInstall
>  
>        mkdir -p $out/lib/php/extensions
> -      cp relay-pkg.so $out/lib/php/extensions/relay.so
> +      cp relay.so $out/lib/php/extensions/relay.so
>        chmod +w $out/lib/php/extensions/relay.so

I think you could replace these 4 lines with one single using the `install` command.
