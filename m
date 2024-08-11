From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mlkit: add tests
Date: Sun, 11 Aug 2024 20:56:51 +0000
Message-ID: <331469.rc1713056814@nixpkgs.nixlore.dev>
In-Reply-To: <331469.patch.abd5b2bb1422@nixpkgs.nixlore.dev>
References: <331469@nixpkgs.nixlore.dev> <331469.patch.abd5b2bb1422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331469#discussion_r1713056814
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/mlkit/default.nix b/pkgs/development/compilers/mlkit/default.nix
> @@ -15,6 +15,15 @@ stdenv.mkDerivation rec {
> [...]
> +  doCheck = true;
> +
> +  checkPhase = ''
> +    echo ==== Running MLKit test suite: test ====
> +    make -C test_dev test
> +    echo ==== Running MLKit test suite: test_prof ====
> +    make -C test_dev test_prof
> +  '';

```suggestion
  checkPhase = ''
    runHook preCheck
    echo ==== Running MLKit test suite: test ====
    make -C test_dev test
    echo ==== Running MLKit test suite: test_prof ====
    make -C test_dev test_prof
    runHook postCheck
  '';
```
