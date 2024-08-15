From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Allow redeploying to interactive tests
Date: Thu, 15 Aug 2024 06:34:10 +0000
Message-ID: <281331.rc1718024142@nixpkgs.nixlore.dev>
In-Reply-To: <281331.rc1711601394@nixpkgs.nixlore.dev>
References: <281331@nixpkgs.nixlore.dev> <281331.rc1711601394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281331#discussion_r1718024142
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

Oh indeed calls to `logger.info()` and the like get sent to stderr. I'll just remove this, since it's not actually related to the PR.
