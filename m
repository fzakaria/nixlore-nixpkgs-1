From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kapacitor: fix build of embedded `libflux` dependency with current rust
Date: Sun, 26 Nov 2023 23:43:47 +0000
Message-ID: <270233.c1826941393@nixpkgs.nixlore.dev>
In-Reply-To: <270233@nixpkgs.nixlore.dev>
References: <270233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270233#issuecomment-1826941393
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR looks great, superb job with the explanatory comments! #ZurichZHF :)

I also tested it on Darwin, where it failed with

```
running tests
ok      github.com/influxdata/kapacitor 0.592s
ok      github.com/influxdata/kapacitor/alert   0.165s
ok      github.com/influxdata/kapacitor/auth    0.159s
--- FAIL: Test_ReportsErrors (0.00s)
panic: httptest: failed to listen on a port: listen tcp6 [::1]:0: bind: operation not permitted [recovered]
        panic: httptest: failed to listen on a port: listen tcp6 [::1]:0: bind: operation not permitted

goroutine 20 [running]:
testing.tRunner.func1.2({0x1015c42e0, 0x1400011e900})
        /nix/store/02cpvad60np366kmsqc3gnixbsw9jvg1-go-1.21.4/share/go/src/testing/testing.go:1545 +0x1c8
testing.tRunner.func1()
        /nix/store/02cpvad60np366kmsqc3gnixbsw9jvg1-go-1.21.4/share/go/src/testing/testing.go:1548 +0x360
panic({0x1015c42e0?, 0x1400011e900?})
        /nix/store/02cpvad60np366kmsqc3gnixbsw9jvg1-go-1.21.4/share/go/src/runtime/panic.go:914 +0x218
net/http/httptest.newLocalListener()
        /nix/store/02cpvad60np366kmsqc3gnixbsw9jvg1-go-1.21.4/share/go/src/net/http/httptest/server.go:71 +0xdc
net/http/httptest.NewUnstartedServer(...)
        /nix/store/02cpvad60np366kmsqc3gnixbsw9jvg1-go-1.21.4/share/go/src/net/http/httptest/server.go:119
net/http/httptest.NewServer({0x1016a93a8?, 0x1016a45e8})
        /nix/store/02cpvad60np366kmsqc3gnixbsw9jvg1-go-1.21.4/share/go/src/net/http/httptest/server.go:106 +0x2c
github.com/influxdata/kapacitor/client/v1_test.newClientWithConfig({0x1016a93a8?, 0x1016a45e8?}, {{0x0, 0x0}, 0x0, {0x0, 0x0}, 0x0, 0x0, 0x0, ...})
        /private/tmp/nix-build-kapacitor-1.7.0.drv-0/source/client/v1/client_test.go:24 +0x4c
github.com/influxdata/kapacitor/client/v1_test.newClient(...)
        /private/tmp/nix-build-kapacitor-1.7.0.drv-0/source/client/v1/client_test.go:20
github.com/influxdata/kapacitor/client/v1_test.Test_ReportsErrors(0x14000103520)
        /private/tmp/nix-build-kapacitor-1.7.0.drv-0/source/client/v1/client_test.go:367 +0x2f8
testing.tRunner(0x14000103520, 0x1016a4258)
        /nix/store/02cpvad60np366kmsqc3gnixbsw9jvg1-go-1.21.4/share/go/src/testing/testing.go:1595 +0xe8
created by testing.(*T).Run in goroutine 1
        /nix/store/02cpvad60np366kmsqc3gnixbsw9jvg1-go-1.21.4/share/go/src/testing/testing.go:1648 +0x33c
FAIL    github.com/influxdata/kapacitor/client/v1       0.250s
FAIL
error: build of '/nix/store/v4lghw163jqjhd2549xii7qykbxzzdhd-kapacitor-1.7.0.drv' on 'ssh://nix@build02.tweag.io' failed: builder for '/nix/store/v4lghw163jqjhd2549xii7qykbxzzdhd-kapacitor-1.7.0.drv' failed with exit code 1;
```

But I was able to fix it by adding a
```
__darwinAllowLocalNetworking = true;
```

There's other packages also doing the same to get around such test failures, see https://github.com/NixOS/nix/pull/1646 for more info (Unfortunately it seems completely undocumented)

I hope you don't mind me pushing the commit here directly!
