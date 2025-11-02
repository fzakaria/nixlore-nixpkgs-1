From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/tests/incus: migrate test suite to runTestOn modules
Date: Sun, 02 Nov 2025 11:58:51 +0000
Message-ID: <401937.rc2484779017@nixpkgs.nixlore.dev>
In-Reply-To: <401937.patch.2c84737d3a45@nixpkgs.nixlore.dev>
References: <401937@nixpkgs.nixlore.dev> <401937.patch.2c84737d3a45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401937#discussion_r2484779017
X-GitHub-Login: mweinelt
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

How does that allow containers to modify sysctls? Can you expand on the mechanism?
