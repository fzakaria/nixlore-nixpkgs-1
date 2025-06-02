From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.apsw: switch test suite
Date: Mon, 02 Jun 2025 21:51:00 +0000
Message-ID: <410077.rc2122225611@nixpkgs.nixlore.dev>
In-Reply-To: <410077.patch.301d2c810d0f@nixpkgs.nixlore.dev>
References: <410077@nixpkgs.nixlore.dev> <410077.patch.301d2c810d0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410077#discussion_r2122225611
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/apsw/default.nix b/pkgs/development/python-modules/apsw/default.nix
> @@ -27,19 +25,13 @@ buildPythonPackage rec {
> [...]
> -    # no lines in errout.txt
> -    "testWriteUnraisable"
> -  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ "testzzForkChecker" ];
> +  # apsw explicitly doesn't use pytest
> +  # see https://github.com/rogerbinns/apsw/issues/548#issuecomment-2891633403
> +  checkPhase = ''
> +    runHook preCheck
> +      python -m apsw.tests

```suggestion
    python -m apsw.tests
```
