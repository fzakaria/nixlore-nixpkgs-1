From: "rafaelrc7" <rafaelrc7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdrpp: 1.1.0 -> 1.2.1
Date: Mon, 11 Aug 2025 02:44:17 +0000
Message-ID: <420930.rc2265577311@nixpkgs.nixlore.dev>
In-Reply-To: <420930.patch.8945102f1322@nixpkgs.nixlore.dev>
References: <420930@nixpkgs.nixlore.dev> <420930.patch.8945102f1322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420930#discussion_r2265577311
X-GitHub-Login: rafaelrc7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sdrpp/package.nix b/pkgs/by-name/sd/sdrpp/package.nix
> @@ -90,7 +91,7 @@ stdenv.mkDerivation rec {
>        --replace "codec2.h" "codec2/codec2.h"
>      # Since the __TIME_ and __DATE__ is canonicalized in the build,
>      # use our qualified version shown in the programs window title.
> -    substituteInPlace core/src/version.h --replace "1.1.0" "$version"
> +    substituteInPlace core/src/version.h --replace "1.1.0" "$version" # Upstream haven't updated their version number from 1.1.0

Sorry if I am mistaken. However, I believe they actually did update the version string. If you open this file (core/src/version.h) either in the selected commit ([a94e2d6](https://github.com/AlexandreRouma/SDRPlusPlus/blob/a94e2d6712a6e5c80d6f6f27052e38be8a2ae0a9/core/src/version.h)) or [master](https://github.com/AlexandreRouma/SDRPlusPlus/blob/master/core/src/version.h), this  file contains "1.2.1" as the version. So this `substituteInPlace` is either unnecessary or wrong

```suggestion
    substituteInPlace core/src/version.h --replace-fail "${version_number}" "$version"
```

or

```suggestion
    substituteInPlace core/src/version.h --replace-fail "1.2.1" "$version"
```

if you believe hardcoding it is better. Regardless, the usage of `--replace-fail` will break the derivation if the version is updated and the version number does not match.
