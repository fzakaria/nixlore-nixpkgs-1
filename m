From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/55] home-assistant: 2024.12.5 -> 2025.1.0
Date: Fri, 03 Jan 2025 15:39:50 +0000
Message-ID: <370625.rc1901912475@nixpkgs.nixlore.dev>
In-Reply-To: <370625.patch.b8327e3728dc@nixpkgs.nixlore.dev>
References: <370625@nixpkgs.nixlore.dev> <370625.patch.b8327e3728dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370625#discussion_r1901912475
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/home-assistant-chip-wheels/default.nix b/pkgs/development/python-modules/home-assistant-chip-wheels/default.nix
> @@ -200,7 +201,7 @@ stdenv.mkDerivation rec {
>          pyelftools
>          pygments
>          pykwalify
> -        pylint
> +        (pylint.overridePythonAttrs { doCheck = pythonOlder "3.13"; })

Why don't we set that in the pylint expression?
