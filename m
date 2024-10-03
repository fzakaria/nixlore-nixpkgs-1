From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 23:36:57 +0000
Message-ID: <346043.rc1786942740@nixpkgs.nixlore.dev>
In-Reply-To: <346043.patch.092b50a92c5b@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.patch.092b50a92c5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786942740
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
> @@ -2269,81 +1118,88 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
> [...]
>          initialPath = ((import ../generic/common-path.nix) { pkgs = prevStage; });
>  
> -        extraNativeBuildInputs =
> -          lib.optionals localSystem.isAarch64 [ prevStage.updateAutotoolsGnuConfigScriptsHook ]
> -          ++ [ prevStage.darwin.apple_sdk.sdkRoot ];
> +        extraNativeBuildInputs = lib.optionals localSystem.isAarch64 [
> +          prevStage.updateAutotoolsGnuConfigScriptsHook
> +        ];

I don’t know about making them unconditional. That’s outside the scope of this change.

> More general remark: does it make sense to migrate to buildPlatform/hostPlatform rather than the confusing localSystem stuff?

That would be a change that should be made to all the stdenv definitions.
