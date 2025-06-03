From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] tests.cuda.db: init
Date: Tue, 03 Jun 2025 23:31:08 +0000
Message-ID: <406740.rc2125116015@nixpkgs.nixlore.dev>
In-Reply-To: <406740.rc2124632121@nixpkgs.nixlore.dev>
References: <406740@nixpkgs.nixlore.dev> <406740.rc2124632121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406740#discussion_r2125116015
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/_cuda/db/default.nix b/pkgs/development/cuda-modules/_cuda/db/default.nix
> @@ -1,65 +1,74 @@
> [...]
> +  ingestLegacyCudnn = import ./ingest_releases_file.nix {
> +    inherit lib;
> +    baseUrlAttr = "base_url";
> +  };
> +  releaseFileModules =
> +    builtins.map ingestTensorrt [ (cudaPackagesPath + "/tensorrt/releases.nix") ]
> +    ++ [
> +      (ingestLegacyCudnn (cudaPackagesPath + "/cudnn/releases.nix"))

True. The list used to include cudnn before I fetched the newer JSONs. Will rip it out
