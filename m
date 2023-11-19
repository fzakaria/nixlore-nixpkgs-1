From: "tribals" <tribals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix failing build of `xkcdpass` due to non-deterministic test
Date: Sun, 19 Nov 2023 19:00:54 +0000
Message-ID: <268540.rc1398476417@nixpkgs.nixlore.dev>
In-Reply-To: <268540.rc1398474346@nixpkgs.nixlore.dev>
References: <268540@nixpkgs.nixlore.dev> <268540.rc1398474346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268540#discussion_r1398476417
X-GitHub-Login: tribals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xkcdpass/default.nix b/pkgs/development/python-modules/xkcdpass/default.nix
> @@ -19,6 +20,13 @@ buildPythonPackage rec {
>      hash = "sha256-zEgC3tTQ6kwDovHPHRTvYndWVF79DpnAX454VDZiedE=";
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/redacted/XKCD-password-generator/commit/72d174a82822af1934c94de1b66fd956230142f5.patch";

Yes, I've just opened it: https://github.com/redacted/XKCD-password-generator/pull/158

(Has been out of time back then.)
