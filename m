From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] slither-analyzer: 0.10.3 -> 0.10.4 | python312Packages.web3: 6.5.0 -> 6.20.3 | python312Packages.pyunormalize: init at 15.1.0 | python312Packages.prettytable: 3.10.1 -> 3.10.2
Date: Wed, 04 Sep 2024 12:35:40 +0000
Message-ID: <337542.rc1743703402@nixpkgs.nixlore.dev>
In-Reply-To: <337542.rc1743602559@nixpkgs.nixlore.dev>
References: <337542@nixpkgs.nixlore.dev> <337542.rc1743602559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337542#discussion_r1743703402
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyunormalize/default.nix b/pkgs/development/python-modules/pyunormalize/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  };
> +
> +  build-system = [
> +    setuptools
> +  ];
> +
> +  pythonImportsCheck = [ "pyunormalize" ];
> +

Did you read the documentation I showed you?
It says that `buildPythonPackage` sets `doCheck = true` by default, and the package needs its own checkPhase. In most cases, just add pytestCheckHook to nativeCheckInputs.
