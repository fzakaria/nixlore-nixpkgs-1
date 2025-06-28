From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.bundlewrap: 4.22.0 -> 4.23.1
Date: Sat, 28 Jun 2025 11:03:22 +0000
Message-ID: <420642.rc2173210645@nixpkgs.nixlore.dev>
In-Reply-To: <420642.patch.c450a25874c1@nixpkgs.nixlore.dev>
References: <420642@nixpkgs.nixlore.dev> <420642.patch.c450a25874c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420642#discussion_r2173210645
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bundlewrap/default.nix b/pkgs/development/python-modules/bundlewrap/default.nix
> @@ -5,58 +5,75 @@
> [...]
> +        requests
> +        tomlkit
> +        librouteros
> +      ]
> +      ++ lib.optionals (pythonOlder "3.11") [
> +        rtoml
> +      ]
> +      ++ (if (pythonOlder "3.10") then [ setuptools ] else [ packaging ]);

We don't have anython older than 3.10 in Nixpkgs, so no need for this.
