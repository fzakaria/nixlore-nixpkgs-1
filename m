From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] archivebox: fix build and add singlefile
Date: Mon, 02 Dec 2024 06:38:52 +0000
Message-ID: <358588.rc1865300577@nixpkgs.nixlore.dev>
In-Reply-To: <358588.patch.018bd5d26808@nixpkgs.nixlore.dev>
References: <358588@nixpkgs.nixlore.dev> <358588.patch.018bd5d26808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358588#discussion_r1865300577
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/archivebox/package.nix b/pkgs/by-name/ar/archivebox/package.nix
> @@ -34,6 +34,7 @@ let
>              "CVE-2022-28346"
>            ];
>          };
> +        dependencies = (old.dependencies or [ ]) ++ (lib.optionals (python.pythonAtLeast "3.12") [ python.pkgs.distutils ]);

```suggestion
        build-system = (old.build-system or [ ]) ++ (lib.optionals (self.pythonAtLeast "3.12") [ self.distutils ]);
```
