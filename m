From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.latexrestricted: init at 0.4.0; latexminted: 0.1.0b9 -> 0.1.0b16
Date: Wed, 04 Sep 2024 12:44:17 +0000
Message-ID: <339361.rc1743718469@nixpkgs.nixlore.dev>
In-Reply-To: <339361.patch.4e57ff32d99e@nixpkgs.nixlore.dev>
References: <339361@nixpkgs.nixlore.dev> <339361.patch.4e57ff32d99e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339361#discussion_r1743718469
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/latexrestricted/default.nix b/pkgs/development/python-modules/latexrestricted/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    inherit pname version;
> +    hash = "sha256-AMfDTruJKejDdXW98VkeeEwELql5566bsL1SutLDpso=";
> +  };
> +
> +  build-system = [
> +    setuptools
> +  ];
> +

```suggestion
  pythonImportsCheck = [ "latexrestricted" ];
  
  # upstream has no tests
  doCheck = false;
```
Could you add `pythonImportsCheck` for a smoke check?
Also, we encourage enabling tests, so we'd like to explicitly disable `checkPhase` if there is no tests.
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#testing-python-packages-testing-python-packages
