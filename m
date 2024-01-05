From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonInterpreters.pypy39_prebuilt: fix `tests` eval
Date: Fri, 05 Jan 2024 16:51:36 +0000
Message-ID: <278950.rc1443114916@nixpkgs.nixlore.dev>
In-Reply-To: <278950.rc1443096759@nixpkgs.nixlore.dev>
References: <278950@nixpkgs.nixlore.dev> <278950.rc1443096759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278950#discussion_r1443114916
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/tests.nix b/pkgs/development/interpreters/python/tests.nix
> @@ -138,7 +138,9 @@ let
>      # test-overrideScope = let
>      #  myPackages = python.pkgs.overrideScope extension;
>      # in assert myPackages.foobar == myPackages.numpy; myPackages.python.withPackages(ps: with ps; [ foobar ]);
> -  } // lib.optionalAttrs (python ? pythonAttr) {
> +    #
> +    # Note: `pythonInterpreters.pypy39_prebuilt.pythonAttr` has `pythonAttr == null`.
> +  } // lib.optionalAttrs (python ? pythonAttr && python.pythonAttr != null) {

Not sure I understand. AFAIU the difference is in prebuilt vs non-prebuild attribute presence in `pkgs`:

```
nix-repl> pythonInterpreters.pypy39.pythonAttr
"pypy39"

nix-repl> pythonInterpreters.pypy39_prebuilt.pythonAttr
null
```
