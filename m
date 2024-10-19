From: "Yethal" <Yethal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/virtualisation: additional configuration options
Date: Sat, 19 Oct 2024 07:37:38 +0000
Message-ID: <349537.rc1807227843@nixpkgs.nixlore.dev>
In-Reply-To: <349537.rc1807111802@nixpkgs.nixlore.dev>
References: <349537@nixpkgs.nixlore.dev> <349537.rc1807111802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349537#discussion_r1807227843
X-GitHub-Login: Yethal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/oci-containers.nix b/nixos/modules/virtualisation/oci-containers.nix
> @@ -262,13 +309,79 @@ let
> [...]
> +            Capabilities to drop from container
> +          '';
> +          example = literalExpression ''
> +            [
> +              SYS_ADMIN
> +            ]
> +          '';
> +        };

I've extended the existing test to cover new config options. I see arion doesn't assert capabilities names either perhaps it's not necessary given a nonexistent capability will cause the service to fail to start
