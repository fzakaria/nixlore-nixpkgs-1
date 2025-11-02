From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/tests/incus: migrate test suite to runTestOn modules
Date: Sun, 02 Nov 2025 12:13:52 +0000
Message-ID: <401937.rc2484785073@nixpkgs.nixlore.dev>
In-Reply-To: <401937.patch.2c84737d3a45@nixpkgs.nixlore.dev>
References: <401937@nixpkgs.nixlore.dev> <401937.patch.2c84737d3a45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401937#discussion_r2484785073
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/incus/incus-tests.nix b/nixos/tests/incus/incus-tests.nix
> @@ -1,500 +1,488 @@
> [...]
> -          machine.wait_until_succeeds(f"incus exec {name} --disable-stdin --force-interactive --project {project} -- /run/current-system/sw/bin/systemctl is-system-running")
> -
> -
> -      def wait_incus_exec_success(name: str, command: str, timeout: int = 900, project: str = "default"):
> -          def check_command(_) -> bool:
> -              status, _ = machine.execute(f"incus exec {name} --disable-stdin --force-interactive --project {project} -- {command}")
> -              return status == 0
> +    networking.nftables.enable = true;

Group with the `trustedInterfaces` setting.
