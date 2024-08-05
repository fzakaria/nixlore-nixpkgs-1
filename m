From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-chrome: 127.0.6533.89 -> 127.0.6533.100, add darwin support
Date: Mon, 05 Aug 2024 09:32:37 +0000
Message-ID: <332229.rc1703834725@nixpkgs.nixlore.dev>
In-Reply-To: <332229.rc1703232902@nixpkgs.nixlore.dev>
References: <332229@nixpkgs.nixlore.dev> <332229.rc1703232902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332229#discussion_r1703834725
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

> I don't use Chrome at all, so I won't really be a good maintainer for it :/

K, as long as running

```
nix-shell maintainers/scripts/update.nix --argstr package google-chrome
```
updates both linux and darwin packages I have no issues with it having no darwin maintainers.

I don't think this should be any much of an effort at all, given we are just unpacking and installing the dmg file. I don't have a darwin system so won't be able to test if it runs properly though.
