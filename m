From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] NixOS: Add support for CDI
Date: Fri, 02 Feb 2024 15:21:22 +0000
Message-ID: <284507.rc1476195819@nixpkgs.nixlore.dev>
In-Reply-To: <284507.rc1472310145@nixpkgs.nixlore.dev>
References: <284507@nixpkgs.nixlore.dev> <284507.rc1472310145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284507#discussion_r1476195819
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/containers.nix b/nixos/modules/virtualisation/containers.nix
> @@ -28,6 +29,26 @@ in
> [...]
> +            {
> +              "cdiVersion": "0.5.0",
> +              "kind": "nvidia.com/gpu",
> +              "devices": [ ... ],
> +              "containerEdits": [ ... ]
> +            }
> +          ''';
> +        }

H'm? The value of `config.virtualisation.containers.cdi.${name}` is going to be an attrset, as the value produced by `fromJSON`. JSON is embeds into our attrsets. It's a feature that we model this value as an attrset and not a json string, because this way we can compose it from a bunch of definitions using the module system. It's probably a good idea to add the hint that users may copy-paste JSON snippets as is and use `fromJSON`. I think it might be misleading to put it in the `example` field though
