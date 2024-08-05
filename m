From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-chrome: 127.0.6533.89 -> 127.0.6533.100, add darwin support
Date: Mon, 05 Aug 2024 08:09:59 +0000
Message-ID: <332229.rc1703711800@nixpkgs.nixlore.dev>
In-Reply-To: <332229.rc1703232902@nixpkgs.nixlore.dev>
References: <332229@nixpkgs.nixlore.dev> <332229.rc1703232902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332229#discussion_r1703711800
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

and would be nice if the darwin package could be updated from linux from using the same update script (obviously we can't run them though). This will make sure it stays updated by ryantm-r (which only runs on x64-linux AFAIK) if we run behind the updates.

And if you want to maintain this, do add yourself to meta.maintainers.
