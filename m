From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wolfram: rename from mathematica for version >= 14.1.0
Date: Fri, 11 Oct 2024 06:49:22 +0000
Message-ID: <347648.rc1796499484@nixpkgs.nixlore.dev>
In-Reply-To: <347648.rc1796204079@nixpkgs.nixlore.dev>
References: <347648@nixpkgs.nixlore.dev> <347648.rc1796204079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347648#discussion_r1796499484
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -36183,17 +36183,37 @@ with pkgs;
> [...]
> +    cudaSupport = true;
> +  };
> +
> +  mathematica-webdoc-cuda = callPackage ../applications/science/math/wolfram {
> +    version = "14.0.0";
> +    webdoc = true;
> +    cudaSupport = true;
> +  };

> This is to reserve the name `mathematica` for older versions. Note that the `name` of the derivation, defined in `default.nix`, is dependent on the found `version`. Therefore, the derivations' names will begin with `mathematica` with the above attributes or `wolfram` without them, reflecting the actual rebranding.

That's good. But since what most people interact with are `nix search` results which show _attribute_ names and `meta.description`s, I'd focus on these details more.
