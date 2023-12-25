From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: eliminate exceptions
Date: Mon, 25 Dec 2023 23:00:51 +0000
Message-ID: <276800.rc1436163479@nixpkgs.nixlore.dev>
In-Reply-To: <276800.patch.576c4f4af509@nixpkgs.nixlore.dev>
References: <276800@nixpkgs.nixlore.dev> <276800.patch.576c4f4af509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276800#discussion_r1436163479
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/flags.nix b/pkgs/development/cuda-modules/flags.nix
> @@ -175,9 +175,10 @@ let
> [...]
>        # archNames :: List String
>        # E.g. [ "Turing" "Ampere" ]
> +      #
> +      # Unknown architectures are rendered as sm_XX gencode flags.
>        archNames = lists.unique (
> -        lists.map (cap: cudaComputeCapabilityToName.${cap} or (throw "missing cuda compute capability"))
> -          cudaCapabilities
> +        lists.map (cap: cudaComputeCapabilityToName.${cap} or "sm_${dropDot cap}") cudaCapabilities

We can make this `warn "Unknown architecture: ${cap}" "sm_${...}"` later. Right now I just want cleaner eval
