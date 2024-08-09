From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Allow redeploying to interactive tests
Date: Fri, 09 Aug 2024 14:43:57 +0000
Message-ID: <281331.rc1711601394@nixpkgs.nixlore.dev>
In-Reply-To: <281331.patch.770bf1ce88ac@nixpkgs.nixlore.dev>
References: <281331@nixpkgs.nixlore.dev> <281331.patch.770bf1ce88ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281331#discussion_r1711601394
X-GitHub-Login: YorikSar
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

```suggestion
$ ./result/bin/nixos-test-driver --rebuild-cmd "$build_cmd"
```

`$build_cmd` has spaces, so should be in quotes to avoid potential issues depending on shell configuration.

`2>machine_output` will consume all stderr output, not just output from the VM. Maybe remove it from the docs to avoid confusion?
