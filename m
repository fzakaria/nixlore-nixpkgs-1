From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apple-sdk: use llvm-readtapi instead of tapi
Date: Tue, 14 Jan 2025 14:39:54 +0000
Message-ID: <372801.rc1914939764@nixpkgs.nixlore.dev>
In-Reply-To: <372801.rc1913112246@nixpkgs.nixlore.dev>
References: <372801@nixpkgs.nixlore.dev> <372801.rc1913112246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372801#discussion_r1914939764
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apple-sdk/package.nix b/pkgs/by-name/ap/apple-sdk/package.nix
> @@ -37,8 +38,10 @@ let
>        (callPackage ./common/remove-disallowed-packages.nix { })
>      ]
>      # Only process stubs and convert them to tbd-v4 if jq is available. This can be made unconditional once
> -    # the bootstrap tools have jq and libtapi.
> -    ++ lib.optional (jq != null) (callPackage ./common/process-stubs.nix { })
> +    # the bootstrap tools have jq and llvm-readtapi.

Should this be draft then? Otherwise bootstrapping will be broken on staging, no?
