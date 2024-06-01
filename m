From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kerberos_server: use krb format generator, plus misc cleanup
Date: Sat, 01 Jun 2024 12:33:59 +0000
Message-ID: <287611.rc1623214366@nixpkgs.nixlore.dev>
In-Reply-To: <287611.patch.195d155a1c43@nixpkgs.nixlore.dev>
References: <287611@nixpkgs.nixlore.dev> <287611.patch.195d155a1c43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287611#discussion_r1623214366
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/kerberos/default.nix b/nixos/modules/services/system/kerberos/default.nix
> @@ -1,75 +1,101 @@
> [...]
> +            realms = mkOption {
> +              type = types.attrsOf realm;
> +              description = ''
> +                The realm(s) to serve keys for.
> +              '';
> +            };
> +          };
> +        }]);

@infinisil, @roberth: AFAIK this is the only place in nixpkgs where `getSubModules` is used in this way. Is this okay, or should it be kept for internal use? (although, I am very unsure of any alternative solution)
