From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh: 2.36.0 -> 2.37.0
Date: Sun, 22 Oct 2023 03:13:59 +0000
Message-ID: <262447.c1773980309@nixpkgs.nixlore.dev>
In-Reply-To: <262447@nixpkgs.nixlore.dev>
References: <262447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262447#issuecomment-1773980309
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zowoq did the default go module change? The package bump required 1.21 

```
nix-build --attr pkgs.gh.passthru.tests
these 2 derivations will be built:
  /nix/store/nqk3ig6kim7g9g45g420vysgif921yhh-gh-2.37.0.drv
  /nix/store/46r6bhzb9x72ccx9cgjhq6xsqmr7hip9-gh-2.37.0-test-version.drv
building '/nix/store/nqk3ig6kim7g9g45g420vysgif921yhh-gh-2.37.0.drv'...
unpacking sources
unpacking source archive /nix/store/p21bbr05r57yihdvisihca10mk1xanrr-source
source root is source
patching sources
updateAutotoolsGnuConfigScriptsPhase
configuring
building
GOOS= GOARCH= GOARM= GOFLAGS= CGO_ENABLED= go build -o script/build script/build.go
go build -trimpath -ldflags "-X github.com/cli/cli/v2/internal/build.Date=1980-01-01 -X github.com/cli/cli/v2/internal/build.Version=2.37.0 -s -w" -o bin/gh ./cmd/gh
context/context.go:7:2: package slices is not in GOROOT (/nix/store/23wrmhyfnwjxc9cvy3lab9xj551ic53c-go-1.20.8/share/go/src/slices)
note: imported by a module that requires go 1.21
exit status 1
build.go: building task `bin/gh` failed.
make: *** [Makefile:17: bin/gh] Error 1
error: builder for '/nix/store/nqk3ig6kim7g9g45g420vysgif921yhh-gh-2.37.0.drv' failed with exit code 2;
       last 14 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/p21bbr05r57yihdvisihca10mk1xanrr-source
       > source root is source
       > patching sources
       > updateAutotoolsGnuConfigScriptsPhase
       > configuring
       > building
       > GOOS= GOARCH= GOARM= GOFLAGS= CGO_ENABLED= go build -o script/build script/build.go
       > go build -trimpath -ldflags "-X github.com/cli/cli/v2/internal/build.Date=1980-01-01 -X github.com/cli/cli/v2/internal/build.Version=2.37.0 -s -w" -o bin/gh ./cmd/gh
       > context/context.go:7:2: package slices is not in GOROOT (/nix/store/23wrmhyfnwjxc9cvy3lab9xj551ic53c-go-1.20.8/share/go/src/slices)
       > note: imported by a module that requires go 1.21
       > exit status 1
       > build.go: building task `bin/gh` failed.
       > make: *** [Makefile:17: bin/gh] Error 1
       For full logs, run 'nix log /nix/store/nqk3ig6kim7g9g45g420vysgif921yhh-gh-2.37.0.drv'.
error: 1 dependencies of derivation '/nix/store/46r6bhzb9x72ccx9cgjhq6xsqmr7hip9-gh-2.37.0-test-version.drv' failed to build
```
