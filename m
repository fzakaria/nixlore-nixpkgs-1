From: "max-niederman" <max-niederman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wolfram: rename from mathematica for version >= 14.1.0
Date: Sat, 12 Oct 2024 21:37:44 +0000
Message-ID: <347648.rc1797780358@nixpkgs.nixlore.dev>
In-Reply-To: <347648.rc1796204079@nixpkgs.nixlore.dev>
References: <347648@nixpkgs.nixlore.dev> <347648.rc1796204079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347648#discussion_r1797780358
X-GitHub-Login: max-niederman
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

I'm in favor of an alias with a warning here, because at least in the near future "Mathematica" is still going to be the more recognizable name, and it seems undesirable for people to accidentally install the old version because they weren't aware of the rebrand.
