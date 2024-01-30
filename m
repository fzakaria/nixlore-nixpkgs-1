From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/kernel-rust: test against 6.7 and testing (6.8rc1)
Date: Tue, 30 Jan 2024 22:06:55 +0000
Message-ID: <285035.rc1472030310@nixpkgs.nixlore.dev>
In-Reply-To: <285035.patch.37ac24e2c7e9@nixpkgs.nixlore.dev>
References: <285035@nixpkgs.nixlore.dev> <285035.patch.37ac24e2c7e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285035#discussion_r1472030310
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/kernel-rust.nix b/nixos/tests/kernel-rust.nix
> @@ -1,30 +1,43 @@
> [...]
>  
> -  testScript = ''
> -    machine.wait_for_unit("default.target")
> -    machine.succeed("modprobe rust_out_of_tree")
> -  '';
> -}
> +  kernels = {
> +    inherit (pkgs.linuxKernel.packages) linux_testing;

Seems weird that linux_testing isn't in vanillaPackages.
