From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.torch: add libnvrtc to torch's runpath
Date: Sun, 02 Jun 2024 21:50:43 +0000
Message-ID: <315694.rc1623658444@nixpkgs.nixlore.dev>
In-Reply-To: <315694.patch.73ddfdca3f56@nixpkgs.nixlore.dev>
References: <315694@nixpkgs.nixlore.dev> <315694.patch.73ddfdca3f56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315694#discussion_r1623658444
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
> @@ -611,6 +611,23 @@ buildPythonPackage rec {
> [...]
>      '';
>  
> +  # See https://github.com/NixOS/nixpkgs/issues/296179
> +  #
> +  # This is a quick hack to add `libnvrtc` to the runpath so that torch can find
> +  # it when it is needed at runtime.
> +  extraRunpaths = [ "${lib.getLib cudaPackages.cuda_nvrtc}/lib" ];
> +  postPhases = lib.optionals (cudaSupport && stdenv.isLinux) [ "postPatchelfPhase" ];

Nit: I don't think `cudaSupport` belongs here. THe reasoning for `isLinux` was that it's lazy (and not entirely correct) way of saying "`postPatchelfPhase` only makes sense on systems that use ELF". Not that it matters a whole lot, because I at least still hope to see  a more generic hook introduced, which would allow removing ad hoc code from torch and other derivations
