From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esphome: fix+pin optional dependencies
Date: Sun, 12 May 2024 20:12:16 +0000
Message-ID: <311160.rc1597706610@nixpkgs.nixlore.dev>
In-Reply-To: <311160.rc1597706333@nixpkgs.nixlore.dev>
References: <311160@nixpkgs.nixlore.dev> <311160.rc1597706333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311160#discussion_r1597706610
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/esphome/default.nix b/pkgs/tools/misc/esphome/default.nix
> @@ -14,6 +14,16 @@ let
> [...]
> +      pillow = super.pillow.overridePythonAttrs (old: rec {
> +        version = "10.2.0";
> +        src = self.fetchPypi {
> +          inherit version;
> +          inherit (old) pname;
> +          hash = "sha256-6H8LLHgVfhLXaGsn1jwHD9ZdmU6N2ubzKODc9KDNAH4=";
> +        };
> +      });

> Alternatively, the [runtime version check](https://github.com/esphome/esphome/blob/47a1710b1ed9da2304d0f17454f0b578d8d1554c/esphome/components/font/__init__.py#L115) could be patched out of the source?

Ouch, that is annoying. Yes let's patch it for now.
