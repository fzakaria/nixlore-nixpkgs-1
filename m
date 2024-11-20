From: "rayhem" <rayhem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.mygene: init at 3.2.2
Date: Wed, 20 Nov 2024 02:43:23 +0000
Message-ID: <347629.rc1849423591@nixpkgs.nixlore.dev>
In-Reply-To: <347629.rc1836101460@nixpkgs.nixlore.dev>
References: <347629@nixpkgs.nixlore.dev> <347629.rc1836101460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347629#discussion_r1849423591
X-GitHub-Login: rayhem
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

The tests in upstream only make requests to exercise the module (it's just a thin wrapper library to facilitate those requests). As I understand, network requests aren't available in a nix build, so there's not much testing to be done beyond ensuring the module is available.
