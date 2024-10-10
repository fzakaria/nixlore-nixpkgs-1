From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wolfram: rename from mathematica for version >= 14.1.0
Date: Thu, 10 Oct 2024 23:12:28 +0000
Message-ID: <347648.rc1796204079@nixpkgs.nixlore.dev>
In-Reply-To: <347648.patch.512b0167478a@nixpkgs.nixlore.dev>
References: <347648@nixpkgs.nixlore.dev> <347648.patch.512b0167478a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347648#discussion_r1796204079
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

I tend to dislike adding these attributes. How about using an alias to point to the new `wolfram` attributes?
