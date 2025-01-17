From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/nixpkgs: add option to specify Nixpkgs source path
Date: Fri, 17 Jan 2025 12:15:29 +0000
Message-ID: <373201.rc1920107338@nixpkgs.nixlore.dev>
In-Reply-To: <373201.rc1920016274@nixpkgs.nixlore.dev>
References: <373201@nixpkgs.nixlore.dev> <373201.rc1920016274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373201#discussion_r1920107338
X-GitHub-Login: rnhmjoj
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

Sure, I had noticed the "\n                           \n                 " in the debug log. Done.
