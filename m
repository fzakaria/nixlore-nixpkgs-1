From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add CPU model support to target platform
Date: Thu, 23 May 2024 19:05:27 +0000
Message-ID: <313539.rc1612181481@nixpkgs.nixlore.dev>
In-Reply-To: <313539.rc1612087778@nixpkgs.nixlore.dev>
References: <313539@nixpkgs.nixlore.dev> <313539.rc1612087778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313539#discussion_r1612181481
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

I made some adjustments so now the function to make the CPU model definition simply can be used for most systems. I decided to keep `zig` in because of `baseline`.
