From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] cudaPackages: enable cross-compilation (take two)
Date: Wed, 20 Mar 2024 17:02:43 +0000
Message-ID: <279952.rc1532476733@nixpkgs.nixlore.dev>
In-Reply-To: <279952.rc1463378951@nixpkgs.nixlore.dev>
References: <279952@nixpkgs.nixlore.dev> <279952.rc1463378951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279952#discussion_r1532476733
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/setup-hooks/extension.nix b/pkgs/development/cuda-modules/setup-hooks/extension.nix
> @@ -1,74 +1,74 @@
> [...]
> +      inherit (final) callPackage;
> +
> +      # NOTE(@connorbaker): We MUST use `lib` from `prev` because the attribute names CAN NOT depend on `final`.
> +      inherit (prev.lib.attrsets) mapAttrs;
> +    in
> +    mapAttrs (_: value: callPackage value { }) setupHooksAttrs;
> +in
> +createSetupHooks {

Sure, I can do that!
