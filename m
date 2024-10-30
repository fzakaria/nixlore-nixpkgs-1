From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] WIP: cudaPackages.hasCudaObjects: init
Date: Wed, 30 Oct 2024 13:29:25 +0000
Message-ID: <351679.rc1822637588@nixpkgs.nixlore.dev>
In-Reply-To: <351679@nixpkgs.nixlore.dev>
References: <351679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351679#discussion_r1822637588
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/test-any-cuda-object/default.nix b/pkgs/development/cuda-modules/test-any-cuda-object/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    // {
> +      inherit preferLocalBuild;
> +      nativeBuildInputs = args'.nativeBuildInputs or [ ] ++ [
> +        cudaPackages.cuda_cuobjdump
> +        fd
> +      ];
> +
> +      __structuredAttrs = true;

Maybe `assert args.__structuredAttrs or false;` with a proper error message
