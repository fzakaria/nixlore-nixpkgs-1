From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk4: fix x64 darwin
Date: Fri, 25 Oct 2024 00:09:28 +0000
Message-ID: <351004.rc1815829773@nixpkgs.nixlore.dev>
In-Reply-To: <351004.rc1815615289@nixpkgs.nixlore.dev>
References: <351004@nixpkgs.nixlore.dev> <351004.rc1815615289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351004#discussion_r1815829773
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gtk/4.x.nix b/pkgs/development/libraries/gtk/4.x.nix
> @@ -131,8 +131,9 @@ stdenv.mkDerivation (finalAttrs: {
>      libXi
>      libXrandr
>      libXrender
> -  ]) ++ lib.optionals stdenv.hostPlatform.isDarwin [
> -    AppKit
> +  ]) ++ lib.optionals (stdenv.hostPlatform.isDarwin
> +                    && lib.versionOlder apple-sdk.version "10.15") [
> +    apple-sdk_10_15

yeah, i noticed the above typo and made a note to use `10.15` and thought i double checked and still managed to do it wrong...
