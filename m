From: "saiintbrisson" <saiintbrisson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pulumi: 3.122.0 -> 3.137.0
Date: Wed, 30 Oct 2024 23:20:52 +0000
Message-ID: <352221.c2448653396@nixpkgs.nixlore.dev>
In-Reply-To: <352221@nixpkgs.nixlore.dev>
References: <352221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352221#issuecomment-2448653396
X-GitHub-Login: saiintbrisson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tried to apply this PR as a patch in a nix flake on an Ubuntu WSL2 instance and got this:
> 
> ```shell
> error: builder for '/nix/store/md0cg0n0fq2qv6x56yz631d1xhzlw9db-pulumi-3.137.0.drv' failed with exit code 1;
>        last 25 log lines:
>        >         panic: fatal: A precondition has failed for path: must not be empty
>        >
>        > goroutine 130 [running]:
>        > testing.tRunner.func1.2({0x25b52c0, 0xc0019ba240})
>        >     /nix/store/klw1ipjsqx1np7pkk833x7sad7f3ivv9-go-1.23.2/share/go/src/testing/testing.go:1632 +0x230
>        > testing.tRunner.func1()
>        >     /nix/store/klw1ipjsqx1np7pkk833x7sad7f3ivv9-go-1.23.2/share/go/src/testing/testing.go:1635 +0x35e
>        > panic({0x25b52c0?, 0xc0019ba240?})
>        >  /nix/store/klw1ipjsqx1np7pkk833x7sad7f3ivv9-go-1.23.2/share/go/src/runtime/panic.go:785 +0x132
>        > github.com/pulumi/pulumi/sdk/v3/go/common/util/contract.failfast(...)
>        >  /build/pulumi/pkg/vendor/github.com/pulumi/pulumi/sdk/v3/go/common/util/contract/failfast.go:23
>        > github.com/pulumi/pulumi/sdk/v3/go/common/util/contract.Requiref(0x68?, {0x2add276?, 0x5?}, {0x2b357a0, 0x11}, {0x0, 0x0, 0x0})
>        >       /build/pulumi/pkg/vendor/github.com/pulumi/pulumi/sdk/v3/go/common/util/contract/require.go:35 +0x199
>        > github.com/pulumi/pulumi/sdk/v3/go/common/workspace.LoadProject({0x0, 0x0})
>        >     /build/pulumi/pkg/vendor/github.com/pulumi/pulumi/sdk/v3/go/common/workspace/loaders.go:90 +0x55
>        > github.com/pulumi/pulumi/pkg/v3/cmd/pulumi.loadProject(0xc002958000, {0xc002996000?, 0x3269be0?})
>        >    /build/pulumi/pkg/cmd/pulumi/new_acceptance_test.go:255 +0x59
>        > github.com/pulumi/pulumi/pkg/v3/cmd/pulumi.TestPulumiNewSetsTemplateTag.func1(0xc002958000)
>        >     /build/pulumi/pkg/cmd/pulumi/new_test.go:1123 +0x275
>        > testing.tRunner(0xc002958000, 0xc002884000)
>        >      /nix/store/klw1ipjsqx1np7pkk833x7sad7f3ivv9-go-1.23.2/share/go/src/testing/testing.go:1690 +0xf4
>        > created by testing.(*T).Run in goroutine 124
>        >         /nix/store/klw1ipjsqx1np7pkk833x7sad7f3ivv9-go-1.23.2/share/go/src/testing/testing.go:1743 +0x390
>        > FAIL github.com/pulumi/pulumi/pkg/v3/cmd/pulumi      0.190s
>        > FAIL
>        For full logs, run 'nix log /nix/store/md0cg0n0fq2qv6x56yz631d1xhzlw9db-pulumi-3.137.0.drv'.
> error: 1 dependencies of derivation '/nix/store/hnzys3qgd2rbrd0ynspqbllvz26szjbr-nix-shell-env.drv' failed to build
> ```

Could you please find the name of the failing test? You can do it by tapping into the full logs and searching for the line with `FAIL:`
