From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix failing build of `xkcdpass` due to non-deterministic test
Date: Sun, 19 Nov 2023 18:44:43 +0000
Message-ID: <268540.rc1398474346@nixpkgs.nixlore.dev>
In-Reply-To: <268540.patch.2ec633e8ae25@nixpkgs.nixlore.dev>
References: <268540@nixpkgs.nixlore.dev> <268540.patch.2ec633e8ae25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268540#discussion_r1398474346
X-GitHub-Login: risicle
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

```suggestion
      name = "fix-non-deterministic-test.patch";
      url = "https://github.com/redacted/XKCD-password-generator/commit/72d174a82822af1934c94de1b66fd956230142f5.patch";
```

Also, did you open a PR for this? We generally try to get patches upstream and make a note when they haven't yet been merged upstream..
