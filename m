From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildGoModule: test output filtering false-positive
Date: Fri, 18 Oct 2024 06:59:36 +0000
Message-ID: <349468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349468
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Working on https://github.com/NixOS/nixpkgs/pull/344853, I noticed that the build was succeeding on darwin even though the tests were clearly failing:

```
mkuimage>     --- FAIL: TestUrootCmdline/template_command (0.91s)
mkuimage>         main_test.go:325: Commandline:  mkuimage -o /private/tmp/nix-build-mkuimage-0-unstable-2024-02-28.drv-0/TestUrootCmdlinetemplate_command888038461/001/u-root-3853005191 -config-file=./testdata/test-config.yaml -v core
mkuimage>         main_test.go:319: Commandline:  mkuimage -o /private/tmp/nix-build-mkuimage-0-unstable-2024-02-28.drv-0/TestUrootCmdlinetemplate_command888038461/002/u-root-567390423 -config-file=./testdata/test-config.yaml -v core
mkuimage>         main_test.go:319: Output:
mkuimage>             06:27:23 INFO Build environment: GOARCH=amd64 GOOS=darwin GOPATH=/private/tmp/nix-build-mkuimage-0-unstable-2024-02-28.drv-0/go CGO_ENABLED=0 GO111MODULE=on GOROOT=/nix/store/r8199g59rmp6ac0lnx86fpk57fbxc3bk-go-1.22.7/share/go PATH=/nix/store/r8199g59rmp6ac0lnx86fpk57fbxc3bk-go-1.22.7/share/go/bin
mkuimage>             06:27:23 WARN GOOS is not linux. Did you mean to set GOOS=linux?
mkuimage>             06:27:23 INFO Skipping package github.com/u-root/u-root/cmds/core/ip because build constraints exclude all Go files
mkuimage>             06:27:24 ERROR Preserving temp dir due to busybox build error
mkuimage>             06:27:24 INFO Keeping temp dir /private/tmp/nix-build-mkuimage-0-unstable-2024-02-28.drv-0/u-root2199371642
mkuimage>             06:27:24 ERROR mkuimage error: error building: gobusybox build failed: finding packages failed: failed to add package github.com/u-root/u-root/cmds/core/init for errors: /private/tmp/nix-build-mkuimage-0-unstable-2024-02-28.drv-0/source/vendor/github.com/u-root/u-root/cmds/core/init/init.go:54:2: undefined: quiet
mkuimage>             /private/tmp/nix-build-mkuimage-0-unstable-2024-02-28.drv-0/source/vendor/github.com/u-root/u-root/cmds/core/init/init.go:56:10: undefined: libinit.SetEnv
mkuimage>             /private/tmp/nix-build-mkuimage-0-unstable-2024-02-28.drv-0/source/vendor/github.com/u-root/u-root/cmds/core/init/init.go:57:10: undefined: libinit.CreateRootfs
mkuimage>             /private/tmp/nix-build-mkuimage-0-unstable-2024-02-28.drv-0/source/vendor/github.com/u-root/u-root/cmds/core/init/init.go:63:8: undefined: osInitGo
mkuimage>             /private/tmp/nix-build-mkuimage-0-unstable-2024-02-28.drv-0/source/vendor/github.com/u-root/u-root/cmds/core/init/init.go:65:22: undefined: libinit.RunCommands
mkuimage>             /private/tmp/nix-build-mkuimage-0-unstable-2024-02-28.drv-0/source/vendor/github.com/u-root/u-root/cmds/core/init/init.go:72:10: undefined: libinit.WaitOrphans
mkuimage>         main_test.go:325: Output:
mkuimage>             06:27:23 INFO Build environment: GOARCH=amd64 GOOS=darwin GOPATH=/private/tmp/nix-build-mkuimage-0-unstable-2024-02-28.drv-0/go CGO_ENABLED=0 GO111MODULE=on GOROOT=/nix/store/r8199g59rmp6ac0lnx86fpk57fbxc3bk-go-1.22.7/share/go PATH=/nix/store/r8199g59rmp6ac0lnx86fpk57fbxc3bk-go-1.22.7/share/go/bin
mkuimage>             06:27:23 WARN GOOS is not linux. Did you mean to set GOOS=linux?
mkuimage>             06:27:23 INFO Skipping package github.com/u-root/u-root/cmds/core/ip because build constraints exclude all Go files
mkuimage>             06:27:24 ERROR Preserving temp dir due to busybox build error
mkuimage>             06:27:24 INFO Keeping temp dir /private/tmp/nix-build-mkuimage-0-unstable-2024-02-28.drv-0/u-root927859253
mkuimage>             06:27:24 ERROR mkuimage error: error building: gobusybox build failed: finding packages failed: failed to add package github.com/u-root/u-root/cmds/core/init for errors: /private/tmp/nix-build-mkuimage-0-unstable-2024-02-28.drv-0/source/vendor/github.com/u-root/u-root/cmds/core/init/init.go:54:2: undefined: quiet
mkuimage>             /private/tmp/nix-build-mkuimage-0-unstable-2024-02-28.drv-0/source/vendor/github.com/u-root/u-root/cmds/core/init/init.go:56:10: undefined: libinit.SetEnv
mkuimage>             /private/tmp/nix-build-mkuimage-0-unstable-2024-02-28.drv-0/source/vendor/github.com/u-root/u-root/cmds/core/init/init.go:57:10: undefined: libinit.CreateRootfs
mkuimage>             /private/tmp/nix-build-mkuimage-0-unstable-2024-02-28.drv-0/source/vendor/github.com/u-root/u-root/cmds/core/init/init.go:63:8: undefined: osInitGo
mkuimage>             /private/tmp/nix-build-mkuimage-0-unstable-2024-02-28.drv-0/source/vendor/github.com/u-root/u-root/cmds/core/init/init.go:65:22: undefined: libinit.RunCommands
mkuimage>             /private/tmp/nix-build-mkuimage-0-unstable-2024-02-28.drv-0/source/vendor/github.com/u-root/u-root/cmds/core/init/init.go:72:10: undefined: libinit.WaitOrphans
mkuimage>         main_test.go:337: mkuimage exit code = 1, want 0
mkuimage> FAIL
mkuimage> FAIL  github.com/u-root/mkuimage/cmd/mkuimage 23.660s
mkuimage> FAIL
mkuimage> Test results for ./cmd/mkuimage: 0
mkuimage> checkPhase completed in 33 seconds
mkuimage> Running phase: installPhase
mkuimage> Running phase: fixupPhase
mkuimage> checking for references to /private/tmp/nix-build-mkuimage-0-unstable-2024-02-28.drv-0/ in /nix/store/h7hkr31xry2ljycamcv4x3dijj3kwx4n-mkuimage-0-unstable-2024-02-28...
mkuimage> patching script interpreter paths in /nix/store/h7hkr31xry2ljycamcv4x3dijj3kwx4n-mkuimage-0-unstable-2024-02-28
mkuimage> stripping (with command strip and flags -S) in  /nix/store/h7hkr31xry2ljycamcv4x3dijj3kwx4n-mkuimage-0-unstable-2024-02-28/bin
```

Tracked this down to this line in buildGoModule, which we use for filtering the test output to decide whether the test failed or not:

 https://github.com/NixOS/nixpkgs/blob/c858402c2a629211153137fb8d39be9fde4694ff/pkgs/build-support/go/module.nix#L249
 
 The intention of that line is to ignore cases where we test a package, but it hasn't got any test files (for our platform). Go would fail in that situation (as we explicitly testing that package) and print something like `build constraints exclude all Go files`. Howerver, I this case the test is invoking `go` again, trying to build a package from it's vendor folder, which fails. The error is then logged and the build fails, but the builder is filtering out that test failure.
 
 Part of the problem is the way we find/test packages, see https://github.com/NixOS/nixpkgs/pull/284568.
This issue should document the problem for now, but it is likely a corner case and also not easy to fix on its own.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/349468
