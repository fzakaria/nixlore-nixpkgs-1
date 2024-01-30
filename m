From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/kernel-rust: test against 6.7 and testing (6.8rc1)
Date: Tue, 30 Jan 2024 22:57:26 +0000
Message-ID: <285035.rc1472083816@nixpkgs.nixlore.dev>
In-Reply-To: <285035.rc1472030310@nixpkgs.nixlore.dev>
References: <285035@nixpkgs.nixlore.dev> <285035.rc1472030310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285035#discussion_r1472083816
X-GitHub-Login: Ma27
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

<del>Uhm it is, I just assumed for whatever reason I don't understand anymore that it isn't and added it manually, sorry.</del>

No it isn't and this time I checked the wrong attribute set. I guess I'll go to sleep now and finish this up tomorrow.
