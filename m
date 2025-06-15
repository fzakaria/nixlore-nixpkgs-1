From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services: openvpn: servers: authUserPass: allow to be a path
Date: Sun, 15 Jun 2025 23:04:57 +0000
Message-ID: <395982.rc2148852528@nixpkgs.nixlore.dev>
In-Reply-To: <395982.patch.5f33d95144f8@nixpkgs.nixlore.dev>
References: <395982@nixpkgs.nixlore.dev> <395982.patch.5f33d95144f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395982#discussion_r2148852528
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/openvpn.nix b/nixos/modules/services/networking/openvpn.nix
> @@ -53,11 +53,15 @@ let
> [...]
> +            "auth-user-pass ${pkgs.writeText "openvpn-credentials-${name}" ''
> +              ${cfg.authUserPass.username}
> +              ${cfg.authUserPass.password}
> +            ''}"
> +          else
> +            "auth-user-pass ${cfg.authUserPass}"
> +        )}
>          }

I think this may be a bad merge? This closing } needs to go away, otherwise nixosTests.openvpn fail. Removing it makes everything pass.
