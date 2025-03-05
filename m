From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: tailscale
Date: Wed, 05 Mar 2025 17:14:30 +0000
Message-ID: <387340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387340
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

```console
$ nix build github:nixos/nixpkgs/227e660edf72cacbfdb31cf2ade2beff9bdb4a90#tailscale
```

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/291794904

### Relevant log output

```console
unpacking 'github:nixos/nixpkgs/227e660edf72cacbfdb31cf2ade2beff9bdb4a90' into the Git cache...
this derivation will be built:
  /nix/store/nm9wkgmqaz6i7fzr363ws5pmja37ijkj-tailscale-1.80.3.drv
building '/nix/store/nm9wkgmqaz6i7fzr363ws5pmja37ijkj-tailscale-1.80.3.drv'...
tailscale> Running phase: unpackPhase
tailscale> unpacking source archive /nix/store/v9zk9mm61y9n5hg0j575v7dj6bjd0w3p-source
tailscale> source root is source
tailscale> Running phase: patchPhase
tailscale> applying patch /nix/store/9yqyzxlf7mqjr29bwyldxk0xpi2hdgk1-325ca13c4549c1af58273330744d160602218af9.patch
tailscale> patching file cmd/tailscale/cli/ssh.go
tailscale> Running phase: updateAutotoolsGnuConfigScriptsPhase
tailscale> Running phase: configurePhase
tailscale> Running phase: buildPhase
tailscale> Building subPackage ./cmd/derper
tailscale> Building subPackage ./cmd/derpprobe
tailscale> Building subPackage ./cmd/tailscaled
tailscale> Building subPackage ./cmd/tsidp
tailscale> Running phase: checkPhase
tailscale> ok   tailscale.com   0.210s
tailscale> ok   tailscale.com/appc      0.167s
tailscale> ?    tailscale.com/appc/appctest     [no test files]
tailscale> ok   tailscale.com/atomicfile        0.151s
tailscale> ok   tailscale.com/chirp     0.651s
tailscale> --- FAIL: TestWhoIsPeerNotFound (0.00s)
tailscale> panic: httptest: failed to listen on a port: listen tcp6 [::1]:0: bind: operation not permitted [recovered]
tailscale>      panic: httptest: failed to listen on a port: listen tcp6 [::1]:0: bind: operation not permitted
tailscale> goroutine 5 [running]:
tailscale> testing.tRunner.func1.2({0x102b07c40, 0x14000039530})
tailscale>      /nix/store/yjqrp3d93mxa2g80j57whyk55xwxgl7r-go-1.23.6/share/go/src/testing/testing.go:1632 +0x1bc
tailscale> testing.tRunner.func1()
tailscale>      /nix/store/yjqrp3d93mxa2g80j57whyk55xwxgl7r-go-1.23.6/share/go/src/testing/testing.go:1635 +0x334
tailscale> panic({0x102b07c40?, 0x14000039530?})
tailscale>      /nix/store/yjqrp3d93mxa2g80j57whyk55xwxgl7r-go-1.23.6/share/go/src/runtime/panic.go:785 +0x124
tailscale> net/http/httptest.newLocalListener()
tailscale>      /nix/store/yjqrp3d93mxa2g80j57whyk55xwxgl7r-go-1.23.6/share/go/src/net/http/httptest/server.go:71 +0xdc
tailscale> net/http/httptest.NewUnstartedServer(...)
tailscale>      /nix/store/yjqrp3d93mxa2g80j57whyk55xwxgl7r-go-1.23.6/share/go/src/net/http/httptest/server.go:119
tailscale> net/http/httptest.NewServer({0x102b951a0, 0x102b91d30})
tailscale>      /nix/store/yjqrp3d93mxa2g80j57whyk55xwxgl7r-go-1.23.6/share/go/src/net/http/httptest/server.go:106 +0x28
tailscale> tailscale.com/client/tailscale.TestWhoIsPeerNotFound(0x14000115520)
tailscale>      /private/tmp/nix-build-tailscale-1.80.3.drv-0/source/client/tailscale/localclient_test.go:39 +0x3c
tailscale> testing.tRunner(0x14000115520, 0x102b91c88)
tailscale>      /nix/store/yjqrp3d93mxa2g80j57whyk55xwxgl7r-go-1.23.6/share/go/src/testing/testing.go:1690 +0xe4
tailscale> created by testing.(*T).Run in goroutine 1
tailscale>      /nix/store/yjqrp3d93mxa2g80j57whyk55xwxgl7r-go-1.23.6/share/go/src/testing/testing.go:1743 +0x314
tailscale> FAIL tailscale.com/client/tailscale  0.193s
tailscale> FAIL
error: builder for '/nix/store/nm9wkgmqaz6i7fzr363ws5pmja37ijkj-tailscale-1.80.3.drv' failed with exit code 1;
       last 25 log lines:
       > --- FAIL: TestWhoIsPeerNotFound (0.00s)
       > panic: httptest: failed to listen on a port: listen tcp6 [::1]:0: bind: operation not permitted [recovered]
       >         panic: httptest: failed to listen on a port: listen tcp6 [::1]:0: bind: operation not permitted
       >
       > goroutine 5 [running]:
       > testing.tRunner.func1.2({0x102b07c40, 0x14000039530})
       >        /nix/store/yjqrp3d93mxa2g80j57whyk55xwxgl7r-go-1.23.6/share/go/src/testing/testing.go:1632 +0x1bc
       > testing.tRunner.func1()
       >     /nix/store/yjqrp3d93mxa2g80j57whyk55xwxgl7r-go-1.23.6/share/go/src/testing/testing.go:1635 +0x334
       > panic({0x102b07c40?, 0x14000039530?})
       >       /nix/store/yjqrp3d93mxa2g80j57whyk55xwxgl7r-go-1.23.6/share/go/src/runtime/panic.go:785 +0x124
       > net/http/httptest.newLocalListener()
       >   /nix/store/yjqrp3d93mxa2g80j57whyk55xwxgl7r-go-1.23.6/share/go/src/net/http/httptest/server.go:71 +0xdc
       > net/http/httptest.NewUnstartedServer(...)
       >     /nix/store/yjqrp3d93mxa2g80j57whyk55xwxgl7r-go-1.23.6/share/go/src/net/http/httptest/server.go:119
       > net/http/httptest.NewServer({0x102b951a0, 0x102b91d30})
       >    /nix/store/yjqrp3d93mxa2g80j57whyk55xwxgl7r-go-1.23.6/share/go/src/net/http/httptest/server.go:106 +0x28
       > tailscale.com/client/tailscale.TestWhoIsPeerNotFound(0x14000115520)
       >  /private/tmp/nix-build-tailscale-1.80.3.drv-0/source/client/tailscale/localclient_test.go:39 +0x3c
       > testing.tRunner(0x14000115520, 0x102b91c88)
       >        /nix/store/yjqrp3d93mxa2g80j57whyk55xwxgl7r-go-1.23.6/share/go/src/testing/testing.go:1690 +0xe4
       > created by testing.(*T).Run in goroutine 1
       >   /nix/store/yjqrp3d93mxa2g80j57whyk55xwxgl7r-go-1.23.6/share/go/src/testing/testing.go:1743 +0x314
       > FAIL tailscale.com/client/tailscale  0.193s
       > FAIL
       For full logs, run 'nix log /nix/store/nm9wkgmqaz6i7fzr363ws5pmja37ijkj-tailscale-1.80.3.drv'.
```

### Additional context

Possibly related to re-enabling tests? https://github.com/NixOS/nixpkgs/pull/386492/commits/079c28fb814d4f6355e8a1e4a59c340d6eb3ca3e

Perhaps needs a __darwinAllowLocalNetwork or whatever that setting is. Will try to test soon.

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.3.0, macOS 15.3.1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/vjbklmp9rjkq8cw7kl4qbi6l71kjdyf3-source`



### Notify maintainers

@mbaillie
@jk
@mfrw
@pyrox0
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/387340
