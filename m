From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] koboldcpp: use python3, fix cuda linkage, patch out unused flags, streamline callPackage args
Date: Tue, 09 Jul 2024 15:57:15 +0000
Message-ID: <325540.rc1670782108@nixpkgs.nixlore.dev>
In-Reply-To: <325540.patch.2da41055fea0@nixpkgs.nixlore.dev>
References: <325540@nixpkgs.nixlore.dev> <325540.patch.2da41055fea0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325540#discussion_r1670782108
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/koboldcpp/package.nix b/pkgs/by-name/ko/koboldcpp/package.nix
> @@ -58,7 +58,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
>  
>    enableParallelBuilding = true;
>  
> -  LD_LIBRARY_PATH = [ addDriverRunpath.driverLink ];
> +  LD_LIBRARY_PATH = [ ] ++ lib.optionals (config.cudaSupport) [ addDriverRunpath.driverLink ];

Another note: this will be read by processes at build time (e.g. it'll make gcc look up files in this directory, and cmake, and so on); harmless, but maybe use a distinguished name, or define something like `makeWrapperArgs`
