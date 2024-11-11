From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.mygene: init at 3.2.2
Date: Mon, 11 Nov 2024 08:05:03 +0000
Message-ID: <347629.rc1836101460@nixpkgs.nixlore.dev>
In-Reply-To: <347629.patch.83b92b30f6af@nixpkgs.nixlore.dev>
References: <347629@nixpkgs.nixlore.dev> <347629.patch.83b92b30f6af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347629#discussion_r1836101460
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mygene/default.nix b/pkgs/development/python-modules/mygene/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  build-system = [ setuptools ];
> +  dependencies = [
> +    biothings-client
> +    requests
> +  ] ++ (if with-pandas then [ pandas ] else [ ]);
> +  pythonImportsCheck = [ "mygene" ] ++ (if with-pandas then [ "pandas" ] else [ ]);
> +

Could you enable tests with `pytestCheckHook`?
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#testing-python-packages-testing-python-packages
