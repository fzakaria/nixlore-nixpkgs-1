From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.evalModules: add graph attribute
Date: Sun, 08 Jun 2025 09:32:07 +0000
Message-ID: <403839.rc2134566557@nixpkgs.nixlore.dev>
In-Reply-To: <403839.patch.5186921dedc5@nixpkgs.nixlore.dev>
References: <403839@nixpkgs.nixlore.dev> <403839.patch.5186921dedc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403839#discussion_r2134566557
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -245,24 +245,22 @@ let
> [...]
> +                specialArgs
> +                ;
> +              _class = class;
> +            }
> +            // specialArgs
> +          );
> +
> +      merged = mergeModules prefix (reverseList collected.modules);

Ping @roberth @infinisil : I wonder why we do reverse list here ?

Playing with performance i figured this adds `3.2% gc.heapSize` (which is about the same this PR adds)
