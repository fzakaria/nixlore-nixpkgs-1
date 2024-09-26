From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zig: commonify & bootstrap
Date: Thu, 26 Sep 2024 09:16:47 +0000
Message-ID: <331011.rc1776695159@nixpkgs.nixlore.dev>
In-Reply-To: <331011.rc1774767545@nixpkgs.nixlore.dev>
References: <331011@nixpkgs.nixlore.dev> <331011.rc1774767545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331011#discussion_r1776695159
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/arocc/package.nix b/pkgs/development/compilers/arocc/package.nix
> @@ -13,13 +13,23 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    nativeBuildInputs = [ zig.hook ];
>  
> +  outputs = [
> +    "out"
> +    "lib"
> +  ];

Great, thanks. I'm not sure this is a good idea though — some of the packages are looking for specific paths under the lib output, and those will probably be silently broken at runtime if we do it this way.  I think it's probably worth the few seconds per file × ~200 files it would take to conditionalize packages that just take it as build inputs, to not have silently broken packages.  There's also not really any need to get everything to eval right now — if you'd rather just fix the packages you care about, and leave the rest for later, that'd be okay too — better to have things be broken loudly than quietly.
