From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.textnets: 0.9.3 -> 0.9.4
Date: Thu, 29 Feb 2024 04:42:57 +0000
Message-ID: <291938.rc1506986239@nixpkgs.nixlore.dev>
In-Reply-To: <291938.patch.cd6e28ab9d31@nixpkgs.nixlore.dev>
References: <291938@nixpkgs.nixlore.dev> <291938.patch.cd6e28ab9d31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291938#discussion_r1506986239
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/textnets/default.nix b/pkgs/development/python-modules/textnets/default.nix
> @@ -59,10 +64,18 @@ buildPythonPackage rec {
> [...]
> -    # Test fails: A warning is triggered because of a deprecation notice by pandas.
> -    # TODO: Try to re-enable it when pandas is updated to 2.1.1
> -    "test_corpus_czech"
> +  # The package has a few deprecation warnings that are thrown during testing (including as furure warnings).
> +  #
> +  # network.py:45 throws a UserWarning when it can't import Cythonized code.
> +  # The .so files aren't present during the build, so let network.py use its pure-python replacement in testing.
> +  # These files will be present when the package is installed.

I guess we can add the following phase to avoid these warnings.

```nix
preCheck = ''
  cd $out
'';
```
For more information, see https://github.com/NixOS/nixpkgs/issues/255262
