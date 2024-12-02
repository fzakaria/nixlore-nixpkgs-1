From: "james-atkins" <james-atkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] archivebox: fix build and add singlefile
Date: Mon, 02 Dec 2024 16:11:59 +0000
Message-ID: <358588.rc1866135577@nixpkgs.nixlore.dev>
In-Reply-To: <358588.rc1865299639@nixpkgs.nixlore.dev>
References: <358588@nixpkgs.nixlore.dev> <358588.rc1865299639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358588#discussion_r1866135577
X-GitHub-Login: james-atkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/archivebox/package.nix b/pkgs/by-name/ar/archivebox/package.nix
> @@ -34,6 +34,7 @@ let
>              "CVE-2022-28346"
>            ];
>          };
> +        dependencies = (old.dependencies or [ ]) ++ (lib.optionals (python.pythonAtLeast "3.12") [ python.pkgs.distutils ]);

This version of django uses distutils for parsing version strings. https://github.com/django/django/blob/stable/3.1.x/django/utils/version.py#L6
