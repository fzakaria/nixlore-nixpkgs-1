From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] NixOS: Add support for CDI
Date: Wed, 31 Jan 2024 14:45:22 +0000
Message-ID: <284507.rc1472931686@nixpkgs.nixlore.dev>
In-Reply-To: <284507.rc1472310145@nixpkgs.nixlore.dev>
References: <284507@nixpkgs.nixlore.dev> <284507.rc1472310145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284507#discussion_r1472931686
X-GitHub-Login: ereslibre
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

I would like to avoid this, tbh. Unless I'm misunderstanding I can totally see a trend of vendors providing tools to auto generate CDI specs based on the detected hardware. These tools will output JSON directly, and I believe is a bit of a burden having to ask people to translate that to attrsets manually.

Unless I'm missing something, I think we are better served by just making sure that the JSON provided is a syntactically valid JSON.
