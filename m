From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghciwatch: init at 0.5.10
Date: Wed, 01 May 2024 17:23:52 +0000
Message-ID: <308276.rc1586536716@nixpkgs.nixlore.dev>
In-Reply-To: <308276.patch.146620937748@nixpkgs.nixlore.dev>
References: <308276@nixpkgs.nixlore.dev> <308276.patch.146620937748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308276#discussion_r1586536716
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghciwatch/package.nix b/pkgs/by-name/gh/ghciwatch/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  GHC_VERSIONS = haskellPackages.ghc.version;
> +
> +  nativeBuildInputs = with haskellPackages; [
> +    ghc
> +    cabal-install
> +    hpack
> +  ];

```suggestion
  doCheck = false;
```

The integration test suite here is _really_ heavy -- it launches something like 200 `ghciwatch`+`ghci` sessions, and it works by waiting for log messages so it can be a little bit flaky (e.g. https://github.com/MercuryTechnologies/ghciwatch/pull/219 upstream). As a result, it adds a lot of time and compute to the build (on my machine, 3.3 minutes with tests, 0.3 minutes without tests).

If you want to run the tests here, that's OK, but it may cause you problems in the future (e.g. in upstream CI we run each test up to 3 times via `cargo-nextest`) and I wouldn't recommend it.
