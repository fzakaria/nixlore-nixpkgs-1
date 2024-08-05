From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-chrome: 127.0.6533.89 -> 127.0.6533.100, add darwin support
Date: Mon, 05 Aug 2024 09:47:17 +0000
Message-ID: <332229.rc1703854126@nixpkgs.nixlore.dev>
In-Reply-To: <332229.rc1703232902@nixpkgs.nixlore.dev>
References: <332229@nixpkgs.nixlore.dev> <332229.rc1703232902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332229#discussion_r1703854126
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/google-chrome/package.nix b/pkgs/by-name/go/google-chrome/package.nix
> @@ -159,116 +168,202 @@ let
> [...]
> +  });
> +
> +  darwin = stdenvNoCC.mkDerivation (finalAttrs: {
> +    inherit pname meta;
> +    version = "127.0.6533.89";
> +
> +    src = fetchurl {
> +      url = "http://dl.google.com/release2/chrome/aclo5k72baz7erlbweyjruguwh2a_127.0.6533.89/GoogleChrome-127.0.6533.89.dmg";

> Sure! But could you give me some "good" examples of ./update.sh scripts? I was looking at the manual, but it only mentions it was possible without any examples.

You could move the linux part to `update_linux ()` bash function. The same goes for `update_darwin ()`. The main part should call the both functions.

https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/applications/editors/android-studio/update.sh

This could be helpful.
