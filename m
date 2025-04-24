From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rancher: 2.11.0 -> 2.11.1
Date: Thu, 24 Apr 2025 21:24:39 +0000
Message-ID: <401531.c2828893561@nixpkgs.nixlore.dev>
In-Reply-To: <401531@nixpkgs.nixlore.dev>
References: <401531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401531#issuecomment-2828893561
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
last 25 log lines:
       >   panic: httptest: failed to listen on a port: listen tcp6 [::1]:0: bind: operation not permitted
       >
       > goroutine 51 [running]:
       > testing.tRunner.func1.2({0x105d33220, 0x140000585c0})
       >   /nix/store/fd2s1z3why92qn8w7j6r0xlarikpv27v-go-1.24.2/share/go/src/testing/testing.go:1734 +0x1ac
       > testing.tRunner.func1()
       >       /nix/store/fd2s1z3why92qn8w7j6r0xlarikpv27v-go-1.24.2/share/go/src/testing/testing.go:1737 +0x334
       > panic({0x105d33220?, 0x140000585c0?})
       >         /nix/store/fd2s1z3why92qn8w7j6r0xlarikpv27v-go-1.24.2/share/go/src/runtime/panic.go:792 +0x124
       > net/http/httptest.newLocalListener()
       >     /nix/store/fd2s1z3why92qn8w7j6r0xlarikpv27v-go-1.24.2/share/go/src/net/http/httptest/server.go:71 +0xdc
       > net/http/httptest.NewUnstartedServer(...)
       >       /nix/store/fd2s1z3why92qn8w7j6r0xlarikpv27v-go-1.24.2/share/go/src/net/http/httptest/server.go:119
       > net/http/httptest.NewServer({0x10605b040, 0x1400050e9d8})
       >    /nix/store/fd2s1z3why92qn8w7j6r0xlarikpv27v-go-1.24.2/share/go/src/net/http/httptest/server.go:106 +0x28
       > github.com/rancher/cli/cmd.TestGetAuthProviders.func1(...)
       >     /private/tmp/nix-build-rancher-2.11.1.drv-0/source/cmd/kubectl_token_test.go:20
       > github.com/rancher/cli/cmd.TestGetAuthProviders(0x14000502fc0)
       >  /private/tmp/nix-build-rancher-2.11.1.drv-0/source/cmd/kubectl_token_test.go:35 +0xac
       > testing.tRunner(0x14000502fc0, 0x1060530e0)
       >       /nix/store/fd2s1z3why92qn8w7j6r0xlarikpv27v-go-1.24.2/share/go/src/testing/testing.go:1792 +0xe4
       > created by testing.(*T).Run in goroutine 1
       >     /nix/store/fd2s1z3why92qn8w7j6r0xlarikpv27v-go-1.24.2/share/go/src/testing/testing.go:1851 +0x374
       > FAIL  github.com/rancher/cli/cmd      0.454s
       > FAIL
       For full logs, run:
         nix log /nix/store/7rkwy5wafmg6afj1gxjrrnm6ds6h8ll6-rancher-2.11.1.drv
```
