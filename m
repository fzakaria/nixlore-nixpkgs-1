From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.objax: disable tests to fix build
Date: Thu, 02 Nov 2023 00:14:12 +0000
Message-ID: <264463.rc1379450030@nixpkgs.nixlore.dev>
In-Reply-To: <264463.rc1379179542@nixpkgs.nixlore.dev>
References: <264463@nixpkgs.nixlore.dev> <264463.rc1379179542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264463#discussion_r1379450030
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/objax/default.nix b/pkgs/development/python-modules/objax/default.nix
> @@ -40,6 +51,23 @@ buildPythonPackage rec {
> [...]
> +    keras
> +    pytestCheckHook
> +    tensorflow
> +  ];
> +
> +  pytestFlagsArray = [
> +    "tests/*.py"
> +  ];

The file names are so bad. This is the only way to do it.
https://docs.pytest.org/en/7.2.x/explanation/goodpractices.html#conventions-for-python-test-discovery
