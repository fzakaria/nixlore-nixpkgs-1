From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pmix_5: init at 5.0.1, {ucx,ucc,openmpi}: add rocm support
Date: Mon, 16 Oct 2023 15:57:10 +0000
Message-ID: <261315.rc1360898453@nixpkgs.nixlore.dev>
In-Reply-To: <261315.patch.0eff748a72c1@nixpkgs.nixlore.dev>
References: <261315@nixpkgs.nixlore.dev> <261315.patch.0eff748a72c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261315#discussion_r1360898453
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12440,17 +12444,73 @@ with pkgs;
>  
>    openmpi = callPackage ../development/libraries/openmpi { };
>  
> -  ouch = callPackage ../tools/compression/ouch { };
> +  openmpi-cuda = openmpi.override {
> +    cudaSupport = true;

The recommend version is to use CUDA support through UCX (see https://www.open-mpi.org/faq/?category=runcuda). ~~Directly activating CUDA support in openmpi-4 is not recommend any more.~~
