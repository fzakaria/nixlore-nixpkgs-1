From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] tests.cuda.db: init
Date: Tue, 03 Jun 2025 23:45:16 +0000
Message-ID: <406740.rc2125129774@nixpkgs.nixlore.dev>
In-Reply-To: <406740.rc2124797035@nixpkgs.nixlore.dev>
References: <406740@nixpkgs.nixlore.dev> <406740.rc2124797035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406740#discussion_r2125129774
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/_cuda/db/json.nix b/pkgs/development/cuda-modules/_cuda/db/json.nix
> @@ -0,0 +1,294 @@
> [...]
> +        ++ [ null ]
> +      )
> +    else
> +      raw.release_product;
> +  releaseLabel = maybeOr (raw.release_label or null) (
> +    builtins.head (
> +      lib.take 1 (
> +        lib.match "^.*_([0-9]{1,2}(\\.[0-9]{1,3}){1,3})\\.json$" (builtins.baseNameOf path) # Forgive me Lord

Not in the JSONs I got a hold of so far. This branch only accommodates for the especially cursed old manifests, and in the newer manifests we should always short-circuit at `raw.release_label`. For that matter the entire file, `json.nix`, is there to handle unwieldy third party inputs in an offline setting and re-export it in a normalized form
