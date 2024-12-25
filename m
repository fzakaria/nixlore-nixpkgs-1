From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] distribution: 3.0.0-rc.1 -> 3.0.0-rc.2
Date: Wed, 25 Dec 2024 21:10:48 +0000
Message-ID: <366219.c2562000674@nixpkgs.nixlore.dev>
In-Reply-To: <366219@nixpkgs.nixlore.dev>
References: <366219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366219#issuecomment-2562000674
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails on darwin with:
```
Running phase: checkPhase
ok      github.com/distribution/distribution/v3/configuration   0.197s
--- FAIL: TestHealthHandler (0.00s)
panic: httptest: failed to listen on a port: listen tcp6 [::1]:0: bind: operation not permitted [recovered]
        panic: httptest: failed to listen on a port: listen tcp6 [::1]:0: bind: operation not permitted

goroutine 23 [running]:
testing.tRunner.func1.2({0x1045e99a0, 0x140000907f0})
        /nix/store/bva4mymi5b2lhvvbccx8ipws89rar1d8-go-1.23.4/share/go/src/testing/testing.go:1632 +0x1bc
testing.tRunner.func1()
        /nix/store/bva4mymi5b2lhvvbccx8ipws89rar1d8-go-1.23.4/share/go/src/testing/testing.go:1635 +0x334
panic({0x1045e99a0?, 0x140000907f0?})
        /nix/store/bva4mymi5b2lhvvbccx8ipws89rar1d8-go-1.23.4/share/go/src/runtime/panic.go:785 +0x124
net/http/httptest.newLocalListener()
        /nix/store/bva4mymi5b2lhvvbccx8ipws89rar1d8-go-1.23.4/share/go/src/net/http/httptest/server.go:71 +0xdc
net/http/httptest.NewUnstartedServer(...)
        /nix/store/bva4mymi5b2lhvvbccx8ipws89rar1d8-go-1.23.4/share/go/src/net/http/httptest/server.go:119
net/http/httptest.NewServer({0x104664060, 0x140000a8390})
        /nix/store/bva4mymi5b2lhvvbccx8ipws89rar1d8-go-1.23.4/share/go/src/net/http/httptest/server.go:106 +0x28
github.com/distribution/distribution/v3/health.TestHealthHandler(0x140000b8d00)
        /private/tmp/nix-build-distribution-3.0.0-rc.2.drv-1/source/health/health_test.go:71 +0x154
testing.tRunner(0x140000b8d00, 0x104660fc0)
        /nix/store/bva4mymi5b2lhvvbccx8ipws89rar1d8-go-1.23.4/share/go/src/testing/testing.go:1690 +0xe4
created by testing.(*T).Run in goroutine 1
        /nix/store/bva4mymi5b2lhvvbccx8ipws89rar1d8-go-1.23.4/share/go/src/testing/testing.go:1743 +0x314
FAIL    github.com/distribution/distribution/v3/health  0.161s
FAIL
```
