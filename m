From: "rolfschr" <rolfschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: Fix libGL.so.1 access for 3d acceleration
Date: Wed, 11 Jun 2025 04:18:40 +0000
Message-ID: <409005.rc2139158562@nixpkgs.nixlore.dev>
In-Reply-To: <409005.rc2138426220@nixpkgs.nixlore.dev>
References: <409005@nixpkgs.nixlore.dev> <409005.rc2138426220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409005#discussion_r2139158562
X-GitHub-Login: rolfschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/virtualbox/default.nix b/pkgs/applications/virtualization/virtualbox/default.nix
> @@ -389,15 +389,18 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    '';
>  
> -  preFixup =
> +  postFixup =
>      optionalString (!headless) ''
>        wrapQtApp $out/bin/VirtualBox
>      ''
> -    # If hardening is disabled, wrap the VirtualBoxVM binary instead of patching

Because `postPatch` seems completely unrelated so I felt no documentation was better than wrong documentation.
