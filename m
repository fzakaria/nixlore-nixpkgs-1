From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.brother-ql: apply patch for PIL
Date: Mon, 11 Dec 2023 12:31:21 +0000
Message-ID: <273044.rc1422399981@nixpkgs.nixlore.dev>
In-Reply-To: <273044.patch.48c5f85442c4@nixpkgs.nixlore.dev>
References: <273044@nixpkgs.nixlore.dev> <273044.patch.48c5f85442c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273044#discussion_r1422399981
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/brother-ql/default.nix b/pkgs/development/python-modules/brother-ql/default.nix
> @@ -25,6 +26,14 @@ buildPythonPackage rec {
> [...]
>  
> +  patches = [
> +    # Make compatible with recent PIL library
> +    (fetchpatch {
> +      url = "https://patch-diff.githubusercontent.com/raw/pklaus/brother_ql/pull/143.patch";
> +      hash = "sha256-w4p64dHn08tqT6/gDPpupIf08yQe8oOm9ItCMaPe2cc=";
> +    })
> +  ];

```suggestion
  patches = [
    (fetchpatch {
    	# Make compatible with Pillow>=10.0; https://github.com/pklaus/brother_ql/pull/143
    	name = "brother-ql-pillow10-compat.patch";
      url = "https://github.com/pklaus/brother_ql/commit/a7e1b94b41f3a6e0f8b365598bc34fb47ca95a6d";
      hash = "...";
    })
  ];
```

We prefer fetching exact commits, instead of mutable references like pull requests. It is also helpful to reference the upstream PR, so people touching the package can check, whether it has been merged in the meantime.

Adding a `name` to a patch, makes it more easily recognizable in the build log, it will not have some opaque `source` name or whatever it is.
