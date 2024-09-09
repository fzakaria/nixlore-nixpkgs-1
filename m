From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/tests: don't include switch-to-configuration in DUT by default
Date: Mon, 09 Sep 2024 13:17:27 +0000
Message-ID: <340445.rc1750243708@nixpkgs.nixlore.dev>
In-Reply-To: <340445.rc1750241377@nixpkgs.nixlore.dev>
References: <340445@nixpkgs.nixlore.dev> <340445.rc1750241377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340445#discussion_r1750243708
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/mutable-users.nix b/nixos/tests/mutable-users.nix
> @@ -63,7 +63,7 @@ import ./make-test-python.nix ({ pkgs, ...} : {
>              expected_hashes[file] = machine.succeed(f"sha256sum {file}")
>              expected_stats[file] = machine.succeed(f"stat {file}")
>  
> -        machine.succeed("/run/current-system/bin/switch-to-configuration dry-activate")
> +        machine.succeed("/run/booted-system/specialisation/mutable/bin/switch-to-configuration dry-activate")

Yes, because /run/current-system at that point is the specialisation, this just makes it more explicit.
