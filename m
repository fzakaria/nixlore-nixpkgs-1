From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/tests/incus: migrate test suite to runTestOn modules
Date: Sun, 02 Nov 2025 15:04:06 +0000
Message-ID: <401937.rc2484857212@nixpkgs.nixlore.dev>
In-Reply-To: <401937.rc2484779017@nixpkgs.nixlore.dev>
References: <401937@nixpkgs.nixlore.dev> <401937.rc2484779017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401937#discussion_r2484857212
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/incus/incus-tests.nix b/nixos/tests/incus/incus-tests.nix
> @@ -1,500 +1,488 @@
> [...]
> +      configuration = {
> +        # Building documentation makes the test unnecessarily take a longer time:
> +        documentation.enable = lib.mkForce false;
> +
> +        boot.initrd.systemd.enable = init == "systemd";
> +
> +        # Arbitrary sysctl modification to ensure containers can update sysctl
> +        boot.kernel.sysctl."net.ipv4.ip_forward" = "1";

This ensures that containers can change sysctls. It's arbitrary in that it's changing a default value, and then we can check that it was properly changed.

It's been a while since this was added, but I think it's part of the validation of the lxc systemd generator.
