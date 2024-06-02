From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.torch: add libnvrtc to torch's runpath
Date: Sun, 02 Jun 2024 21:36:38 +0000
Message-ID: <315694.rc1623656583@nixpkgs.nixlore.dev>
In-Reply-To: <315694.patch.73ddfdca3f56@nixpkgs.nixlore.dev>
References: <315694@nixpkgs.nixlore.dev> <315694.patch.73ddfdca3f56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315694#discussion_r1623656583
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
> @@ -611,6 +611,23 @@ buildPythonPackage rec {
>        install_name_tool -change @rpath/libc10.dylib $lib/lib/libc10.dylib $lib/lib/libshm.dylib
>      '';
>  
> +  # See https://github.com/NixOS/nixpkgs/issues/296179
> +  #
> +  # This is a quick hack to add `libnvrtc` to the runpath so that torch can find
> +  # it when it is needed at runtime.
> +  extraRunpaths = [ "${lib.getLib cudaPackages.cuda_nvrtc}/lib" ];

This needs to be wrapped in `optionals cudaSupport`, otherwise the vanilla nixpkgs instance's `torch` would also depend on non-free cuda
