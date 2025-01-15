From: "alapshin" <alapshin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: androidenv: extras;google;auto not found
Date: Wed, 15 Jan 2025 09:41:27 +0000
Message-ID: <373785.c2592140126@nixpkgs.nixlore.dev>
In-Reply-To: <373785@nixpkgs.nixlore.dev>
References: <373785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373785#issuecomment-2592140126
X-GitHub-Login: alapshin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I can tell, this package is present in `repo.json` that is used for building android environment: https://github.com/NixOS/nixpkgs/blob/05c7a5dd404ff39dff5378f90ef65ef2d4008965/pkgs/development/mobile/androidenv/repo.json#L15377

However, it is located under `packages` section instead of `extras` and there are two versions of it `2.0` and `2.1`.

When querying available packages via `./querypackages.sh packages` from nixpkgs it shows up as
```
"packages"."extras"."2.0": Android Auto Desktop Head Unit Emulator
"packages"."extras"."2.1": Android Auto Desktop Head Unit Emulator
```

But it doesn't show up when querying extras `./querypackages.sh extras`.

It seems existing nixpkgs logic for androidenv can't handle this repo structure, but I don't have much experience with it.
