From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] tests.cuda.db: init
Date: Tue, 03 Jun 2025 23:40:25 +0000
Message-ID: <406740.rc2125125257@nixpkgs.nixlore.dev>
In-Reply-To: <406740.rc2124789634@nixpkgs.nixlore.dev>
References: <406740@nixpkgs.nixlore.dev> <406740.rc2124789634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406740#discussion_r2125125257
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/_cuda/db/json.nix b/pkgs/development/cuda-modules/_cuda/db/json.nix
> @@ -0,0 +1,294 @@
> [...]
> +      if perSystem.license or null != null then
> +        perSystem.license
> +      else if productName == "cuda" then
> +        lib.licenses.nvidiaCudaRedist.shortName
> +      else if productName != null then
> +        productName
> +      else
> +        null

> These last two cases are equivalent to just productName

👍🏿 

> Also, why can this be null?

https://developer.download.nvidia.com/compute/cuda/redist/redistrib_11.4.1.json
