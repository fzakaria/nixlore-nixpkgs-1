From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esphome: fix+pin optional dependencies
Date: Sun, 12 May 2024 20:27:49 +0000
Message-ID: <311160.rc1597708772@nixpkgs.nixlore.dev>
In-Reply-To: <311160.rc1597706453@nixpkgs.nixlore.dev>
References: <311160@nixpkgs.nixlore.dev> <311160.rc1597706453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311160#discussion_r1597708772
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

[Since the source code explicitly enforces that the pinned version matches exactly at runtime](https://github.com/esphome/esphome/blob/47a1710b1ed9da2304d0f17454f0b578d8d1554c/esphome/components/font/__init__.py#L115), either the dependency must be pinned to match the requirement, or the linked line in the source must be patched to relax its check alongside `pythonRelaxDeps` also relaxing the build-time pip requirement.

(Note: I'm happy to take either approach so long as it works with pillow 10.3.0, I just chose to provide the less invasive change first because it requires less patching of the esphome source)
