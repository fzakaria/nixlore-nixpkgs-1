From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 8.1.3 -> 8.2.0
Date: Thu, 21 Dec 2023 17:15:12 +0000
Message-ID: <267666.rc1434324175@nixpkgs.nixlore.dev>
In-Reply-To: <267666.rc1434314478@nixpkgs.nixlore.dev>
References: <267666@nixpkgs.nixlore.dev> <267666.rc1434314478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267666#discussion_r1434324175
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
> @@ -53,19 +54,19 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
>    depsBuildBuild = [ buildPackages.stdenv.cc ]
>      ++ lib.optionals hexagonSupport [ pkg-config ];
>  
>    nativeBuildInputs = [
>      makeWrapper removeReferencesTo
> -    pkg-config flex bison meson ninja
> +    pkg-config flex bison dtc meson ninja

It's required if the `fdt` meson option is enabled.
