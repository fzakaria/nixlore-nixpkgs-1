From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/strings: allow CA paths in isStorePath
Date: Wed, 05 Mar 2025 13:31:32 +0000
Message-ID: <387277.rc1981399871@nixpkgs.nixlore.dev>
In-Reply-To: <387277.patch.7a07cc0da978@nixpkgs.nixlore.dev>
References: <387277@nixpkgs.nixlore.dev> <387277.patch.7a07cc0da978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387277#discussion_r1981399871
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
> @@ -545,6 +546,12 @@ runTests {
>          nonAbsolute = isStorePath (concatStrings (tail (stringToCharacters goodPath)));
>          asPath = isStorePath (/. + goodPath);
>          otherPath = isStorePath "/something/else";
> +
> +        caPath = isStorePath goodCAPath;
> +        caPathAppendix = isStorePath
> +          "${goodCAPath}/bin/python";
> +        caAsPath = isStorePath (/. + goodCAPath);

`/. + output` is generally not desirable, as it's usually not necessary, and requires IFD to do anything with it, but it's good to specify the behavior for this kind of value anyway.
