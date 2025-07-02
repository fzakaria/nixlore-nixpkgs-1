From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] libxml2: split to multiple versions, init libxml2_13, add patch for 5 CVEs
Date: Wed, 02 Jul 2025 23:34:00 +0000
Message-ID: <421740.rc2181152940@nixpkgs.nixlore.dev>
In-Reply-To: <421740.rc2181037263@nixpkgs.nixlore.dev>
References: <421740@nixpkgs.nixlore.dev> <421740.rc2181037263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421740#discussion_r2181152940
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libxml2/default.nix b/pkgs/development/libraries/libxml2/default.nix
> @@ -1,167 +1,21 @@
> [...]
> -      pkg-config = testers.hasPkgConfigModules {
> -        package = finalAttrs.finalPackage;
> -      };
> -      cmake-config = testers.hasCmakeConfigModules {
> -        moduleNames = [ "LibXml2" ];
> -        package = finalAttrs.finalPackage;
> +  packages = {
> +    libxml2_2_14 = callPackage ./common.nix {

Convention with other packages, where all the available versions have a same naming convention, and a package pointing to the latest/stable version. For example there's `dotnet-sdk = dotnetCorePackages.sdk_8_0` or `ruby = ruby_3_3`.

On the other hand whenever libxml2 2.15 would come out, probably no one would use 2.14 (unless similar incompatibilities). Probably it's better to not have this extra alias
