From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esphome: fix+pin optional dependencies
Date: Sun, 12 May 2024 20:44:50 +0000
Message-ID: <311160.rc1597711053@nixpkgs.nixlore.dev>
In-Reply-To: <311160.rc1597706453@nixpkgs.nixlore.dev>
References: <311160@nixpkgs.nixlore.dev> <311160.rc1597706453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311160#discussion_r1597711053
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/esphome/default.nix b/pkgs/tools/misc/esphome/default.nix
> @@ -36,11 +46,20 @@ python.pkgs.buildPythonApplication rec {
> [...]
> -  pythonRelaxDeps = true;
> +  pythonRelaxDeps = [
> +    "aioesphomeapi"
> +    "cryptography"
> +    "kconfiglib"
> +    "tornado"
> +    "zeroconf"
> +  ];

Works for me, done.
