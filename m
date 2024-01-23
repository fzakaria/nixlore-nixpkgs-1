From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] cudaPackages: enable cross-compilation (take two)
Date: Tue, 23 Jan 2024 14:37:45 +0000
Message-ID: <279952.rc1463378951@nixpkgs.nixlore.dev>
In-Reply-To: <279952.patch.cd632d812adc@nixpkgs.nixlore.dev>
References: <279952@nixpkgs.nixlore.dev> <279952.patch.cd632d812adc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279952#discussion_r1463378951
X-GitHub-Login: SomeoneSerge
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

Not sure I get this. Why do we need `mapAttrs`?
