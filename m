From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] libxml2: split to multiple versions, init libxml2_13, add patch for 5 CVEs
Date: Wed, 02 Jul 2025 21:51:10 +0000
Message-ID: <421740.rc2181037263@nixpkgs.nixlore.dev>
In-Reply-To: <421740.patch.2da008e2ee4e@nixpkgs.nixlore.dev>
References: <421740@nixpkgs.nixlore.dev> <421740.patch.2da008e2ee4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421740#discussion_r2181037263
X-GitHub-Login: jtojnar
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

Why have this versioned?
