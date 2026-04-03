From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] darwin: installBinaryPackage init and refactoring of darwin apps
Date: Fri, 03 Apr 2026 21:41:57 +0000
Message-ID: <293498.rc3034504607@nixpkgs.nixlore.dev>
In-Reply-To: <293498.patch.e47abdbbf6ed@nixpkgs.nixlore.dev>
References: <293498@nixpkgs.nixlore.dev> <293498.patch.e47abdbbf6ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293498#discussion_r3034504607
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/install-binary-package/default.nix b/pkgs/os-specific/darwin/install-binary-package/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    finalAttrs:
> +    {
> +      appName ? ".",
> +      nativeBuildInputs ? [ ],
> +      ...
> +    }@args:
> +    let
> +      hasPhase = args: phase: if args ? "${phase}" then false else true;

Would you mind explaining the logic behind this `hasPhase` helper function? I mean, why is it `false` when the attribute is present?

If the current semantic is intended, it can be simplified as `hasPhase = args: phase: !(args ? "${phase}")`.

If it actually means `hasPhase = args: phase: args ? "${phase}"`, it is essentially a flipped `hasAttr` and could get in-lined for clarity.
