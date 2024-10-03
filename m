From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 23:31:46 +0000
Message-ID: <346043.rc1786940121@nixpkgs.nixlore.dev>
In-Reply-To: <346043.patch.092b50a92c5b@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.patch.092b50a92c5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786940121
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
> @@ -542,119 +578,105 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
> [...]
>              postLinkSignHook = prevStage.darwin.postLinkSignHook.override { inherit (selfDarwin) sigtool; };
>  
> -            # Rewrap binutils with the real Libsystem
> +            adv_cmds = superDarwin.adv_cmds.override {
> +              # Break an infinite recursion between CMake and libtapi. CMake requires adv_cmds.ps, and adv_cmds
> +              # requires a newer SDK that requires libtapi to build, which requires CMake.
> +              inherit (prevStage) apple-sdk_11;
> +            };

Probably.
