From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/incus: init module and tests
Date: Sat, 28 Oct 2023 14:12:00 +0000
Message-ID: <262347.rc1375260315@nixpkgs.nixlore.dev>
In-Reply-To: <262347.patch.3132ba6cdaf6@nixpkgs.nixlore.dev>
References: <262347@nixpkgs.nixlore.dev> <262347.patch.3132ba6cdaf6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262347#discussion_r1375260315
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/incus.nix b/nixos/modules/virtualisation/incus.nix
> @@ -0,0 +1,235 @@
> [...]
> +                config = {
> +                  source = "/var/lib/incus/storage-pools/default";
> +                };
> +              }
> +            ];
> +          }
> +        '';
> +      };

While this is quite a large expression, it only seems to use simple types, and the `literalExpression` can therefore be removed.

https://github.com/NixOS/nixpkgs/blob/c8e7ce71bbdb32ae51f53a6c5f6810c5e0a7e1e4/lib/options.nix#L373-L380
