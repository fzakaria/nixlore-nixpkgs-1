From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.unicode-slugify: drop nose dependency
Date: Fri, 26 Jul 2024 23:26:23 +0000
Message-ID: <329998.rc1693687749@nixpkgs.nixlore.dev>
In-Reply-To: <329998.rc1693681540@nixpkgs.nixlore.dev>
References: <329998@nixpkgs.nixlore.dev> <329998.rc1693681540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329998#discussion_r1693687749
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unicode-slugify/default.nix b/pkgs/development/python-modules/unicode-slugify/default.nix
> @@ -18,15 +18,22 @@ buildPythonPackage rec {
> [...]
>    };
>  
> +  patches = [
> +    ./use_pytest_instead_of_nose.patch
> +    (fetchpatch {
> +      url = "https://github.com/mozilla/unicode-slugify/pull/41/commits/a18826f440d0b74e536f5e32ebdcf30e720f20d8.patch";
> +      hash = "sha256-B27psp0XI5GhoR0l5lFpUOh88hHzjJYzJS5PnIkfFws=";
> +    })

Oh right so
`github.com/mozilla/unicode-slugify/commit/<hash>`
is the same as
`github.com/mozilla/unicode-slugify/pull/<id>/commits/<hash>`
