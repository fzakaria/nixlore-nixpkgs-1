From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bob: fix vulnerable dependencies
Date: Fri, 03 May 2024 11:26:55 +0000
Message-ID: <307213.rc1589079903@nixpkgs.nixlore.dev>
In-Reply-To: <307213.patch.39d27661d511@nixpkgs.nixlore.dev>
References: <307213@nixpkgs.nixlore.dev> <307213.patch.39d27661d511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307213#discussion_r1589079903
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bob/default.nix b/pkgs/development/tools/build-managers/bob/default.nix
> @@ -11,9 +17,18 @@ buildGoModule rec {
>      hash = "sha256-zmWfOLBb+GWw9v6LdCC7/WaP1Wz7UipPwqkmI1+rG8Q=";
>    };
>  
> +  patches = [
> +    # Fix vulnerable dependencies
> +    # Backport of https://github.com/benchkram/bob/pull/387
> +    (fetchpatch {
> +      url = "https://github.com/katexochen/bob/commit/5020e6fafbfbcb1b3add5d936886423ce882793d.patch";

Can you please put the patch directly in nixpkgs source? This would make sure the package builds even if you end up removing your fork.
