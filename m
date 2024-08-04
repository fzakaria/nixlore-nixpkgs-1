From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-chrome: 127.0.6533.89 -> 127.0.6533.100, add darwin support
Date: Sun, 04 Aug 2024 14:56:53 +0000
Message-ID: <332229.rc1703244667@nixpkgs.nixlore.dev>
In-Reply-To: <332229.rc1703232902@nixpkgs.nixlore.dev>
References: <332229@nixpkgs.nixlore.dev> <332229.rc1703232902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332229#discussion_r1703244667
X-GitHub-Login: 4evy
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

~I can't actually say for sure because querying old versions on the XML POST request always gives you the latest version, unless I'm doing it wrong... So I would imagine it changes each time~

It does change each time

https://github.com/ulixee/chrome-versions/blob/767cf52fcd0f437344adadaed8e192fd43d56585/versions.json#L3

https://github.com/ulixee/chrome-versions/blob/210082d70450d54a7f9fdea0e490ed286866fddf/versions.json#L3

P.S: I notice something interesting tho both Windows x64 and macOS arm64 have almost same hash?

```console
# Windows x32
oct5rowwm5fvvxipazq2wlma2u

# Windows x64
acljsqmj242ipgr5z4ha6ymv5ita

# macOS
aclo5k72baz7erlbweyjruguwh2a
```
