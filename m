From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Allow redeploying to interactive tests
Date: Fri, 09 Aug 2024 15:31:03 +0000
Message-ID: <281331.rc1711681334@nixpkgs.nixlore.dev>
In-Reply-To: <281331.rc1711601394@nixpkgs.nixlore.dev>
References: <281331@nixpkgs.nixlore.dev> <281331.rc1711601394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281331#discussion_r1711681334
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/running-nixos-tests-interactively.section.md b/nixos/doc/manual/development/running-nixos-tests-interactively.section.md
> @@ -90,6 +107,35 @@ $ ./result/bin/nixos-test-driver --keep-vm-state
> [...]
> +
> +You can also specify the rebuild command at the command line when the driver is
> +first launched. Then `rebuild()` can be called without arguments.
> +
> +```ShellSession
> +$ build_cmd="nix-build . -A nixosTests.login.driverInteractive"
> +$ eval $build_cmd
> +$ ./result/bin/nixos-test-driver --rebuild-cmd $build_cmd 2>machine_output

Good call on the quotes.

What stderr output are you worried about? Python errors, for instance, are output to stdout.

I added it to the docs because in my experience the interactive driver is extremely irritating to use with the VM output clogging up the interactive terminal, and it took me a while to realise I could redirect it.
