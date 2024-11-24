From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.tinygrad: 0.9.2 -> 0.10.0
Date: Sun, 24 Nov 2024 22:56:38 +0000
Message-ID: <357177.rc1855567225@nixpkgs.nixlore.dev>
In-Reply-To: <357177.rc1855551102@nixpkgs.nixlore.dev>
References: <357177@nixpkgs.nixlore.dev> <357177.rc1855551102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357177#discussion_r1855567225
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tinygrad/default.nix b/pkgs/development/python-modules/tinygrad/default.nix
> @@ -210,6 +214,6 @@ buildPythonPackage rec {
>      license = lib.licenses.mit;
>      maintainers = with lib.maintainers; [ GaetanLepage ];
>      # Requires unpackaged pyobjc-framework-libdispatch and pyobjc-framework-metal
> -    broken = stdenv.hostPlatform.isDarwin;
> +    badPlatforms = [ lib.systems.inspect.patterns.isDarwin ];

Yes, this is right, however, tests immediately segfault on darwin:
```
/nix/store/q851hnzyqk71rxpbng4asrk7kjhisrll-pytest-check-hook/nix-support/setup-hook: line 53: 99669 Abort trap: 6
```
