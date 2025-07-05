From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] formats.kdl: init
Date: Sat, 05 Jul 2025 07:34:58 +0000
Message-ID: <412029.rc2186910486@nixpkgs.nixlore.dev>
In-Reply-To: <412029.patch.e41739278171@nixpkgs.nixlore.dev>
References: <412029@nixpkgs.nixlore.dev> <412029.patch.e41739278171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412029#discussion_r2186910486
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -988,4 +990,172 @@ optionalAttrs allowAliases aliases
> [...]
> +                  description = ''
> +                    The actual KDL value.
> +                  '';
> +                };
> +              };
> +            })
> +            // {
> +              description = "submodule: { type = /* type annotation */; value = /* KDL value */; }";

`submoduleWith` allows setting a type description "properly". that's already used in the `node` type. how come the difference?

https://github.com/NixOS/nixpkgs/blob/63f04ed69c86f274fd3243c41f32f01cfb935b86/lib/types.nix#L1165-L1172
