From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esphome: fix+pin optional dependencies
Date: Sun, 12 May 2024 20:10:38 +0000
Message-ID: <311160.rc1597706333@nixpkgs.nixlore.dev>
In-Reply-To: <311160.patch.a96557c29a94@nixpkgs.nixlore.dev>
References: <311160@nixpkgs.nixlore.dev> <311160.patch.a96557c29a94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311160#discussion_r1597706333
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

Pillow 10.3.0 will be fine, so unpinning will be sufficient and is preferred.
