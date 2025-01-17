From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/nixpkgs: add option to specify Nixpkgs source path
Date: Fri, 17 Jan 2025 11:13:07 +0000
Message-ID: <373201.rc1920016274@nixpkgs.nixlore.dev>
In-Reply-To: <373201.patch.9ecb30b097d2@nixpkgs.nixlore.dev>
References: <373201@nixpkgs.nixlore.dev> <373201.patch.9ecb30b097d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373201#discussion_r1920016274
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py
> @@ -57,7 +58,30 @@ def to_attr(self, *attrs: str) -> str:
> [...]
> +                    f"""
> +                      (import <nixpkgs/nixos> {{
> +                        configuration = {{
> +                          imports = [ {nixos_config} ];
> +                          _module.check = false;
> +                        }};
> +                      }}).config.nixpkgs.source
> +                    """,

Nit, but probably applying `textwrap.dedent` is a good idea here, otherwise it will unnecessary pass a very long string (and it will especially be bad in the logs if enabled).
