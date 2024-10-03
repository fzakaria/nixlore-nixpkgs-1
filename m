From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 13:47:32 +0000
Message-ID: <346043.rc1786259835@nixpkgs.nixlore.dev>
In-Reply-To: <346043.patch.3e5acdacdd54@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.patch.3e5acdacdd54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786259835
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
> @@ -46,6 +48,14 @@ let
> [...]
>  
> +  # Sanitizers require 10.13 or newer. Instead of disabling them for most x86_64-darwin users,
> +  # build them with a newer SDK and the default (10.12) deployment target.
> +  apple-sdk' =
> +    if lib.versionOlder (lib.getVersion apple-sdk) "10.13" then
> +      apple-sdk_10_13.override { enableBootstrap = true; }
> +    else
> +      apple-sdk.override { enableBootstrap = true; };

Your days are numbered, little conditional.
