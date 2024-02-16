From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.lexilang: init at 1.0.1
Date: Fri, 16 Feb 2024 20:33:39 +0000
Message-ID: <281850.rc1492961085@nixpkgs.nixlore.dev>
In-Reply-To: <281850.rc1492898397@nixpkgs.nixlore.dev>
References: <281850@nixpkgs.nixlore.dev> <281850.rc1492898397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281850#discussion_r1492961085
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lexilang/default.nix b/pkgs/development/python-modules/lexilang/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    sha256 = "sha256-QAKJZRc29GssiLX2q9oRr5SYfaTDDrlk7EELiMxWiSU";
> +  };
> +
> +  nativeBuildInputs = [
> +    setuptools
> +  ];
> +
> +  doCheck = false;

https://github.com/LibreTranslate/LexiLang/blob/main/test.py

I think this is the only test. I'm not sure about the dictionary files linked, but they're also not part of the sdist.

```nix
checkPhase = ''
  runHook preCheck
  ${python.interpreter} test.py
  runHook postCheck
'';
