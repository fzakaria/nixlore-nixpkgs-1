From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add CPU model support to target platform
Date: Thu, 23 May 2024 17:43:28 +0000
Message-ID: <313539.rc1612091763@nixpkgs.nixlore.dev>
In-Reply-To: <313539.rc1612087778@nixpkgs.nixlore.dev>
References: <313539@nixpkgs.nixlore.dev> <313539.rc1612087778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313539#discussion_r1612091763
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
> @@ -421,6 +421,61 @@ rec {
> [...]
> +        llvm = "apple-m2";
> +        zig = "apple_m2";
> +      };
> +      cortex_a53 = mkCpuModel {
> +        llvm = "cortex-a53";
> +        gnu = "cortex-a53";
> +        zig = "cortex_a53";
> +      };

That's true though in the case of Apple Silicon, the model isn't supported by GCC yet. Should I make a simple wrapper which generates the names from a single name?
