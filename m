From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] koboldcpp: use python3, fix cuda linkage, patch out unused flags, streamline callPackage args
Date: Fri, 12 Jul 2024 01:05:10 +0000
Message-ID: <325540.rc1674912898@nixpkgs.nixlore.dev>
In-Reply-To: <325540.patch.2da41055fea0@nixpkgs.nixlore.dev>
References: <325540@nixpkgs.nixlore.dev> <325540.patch.2da41055fea0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325540#discussion_r1674912898
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/koboldcpp/package.nix b/pkgs/by-name/ko/koboldcpp/package.nix
> @@ -28,38 +29,53 @@
> [...]
>  
> +  makeWrapperArgs = lib.optionalString config.cudaSupport ''
> +    --prefix LD_LIBRARY_PATH: "${lib.makeLibraryPath [ addDriverRunpath.driverLink ]}"
> +  '';
> +
> +  containsValidCapability = lib.any (
> +    x: x == builtins.head cudaCapabilities
> +  ) cudaPackages.cudaFlags.cudaCapabilities;

I think it's ok to leave this logic out; the default you've set after `cudaCapabilities ? ...` is guaranteed to be correct, and if the package is called with different args it must be that the user supplied them in an override; the user probably knows better what they want
