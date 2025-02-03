From: "osnyx" <osnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-container-registry: Add workaround for failing upstream tests
Date: Mon, 03 Feb 2025 13:33:31 +0000
Message-ID: <379093.c2631020908@nixpkgs.nixlore.dev>
In-Reply-To: <379093@nixpkgs.nixlore.dev>
References: <379093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379093#issuecomment-2631020908
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good: This indeed fixes the azure test.
Bad: build is still broken due to TestRegulatorEnterExit.

```
Running phase: checkPhase
ok      github.com/docker/distribution/configuration    0.042s
ok      github.com/docker/distribution/context  2.008s
ok      github.com/docker/distribution/health   0.007s
ok      github.com/docker/distribution/health/api       0.004s
ok      github.com/docker/distribution/health/checks    0.213s
ok      github.com/docker/distribution/internal/feature 0.004s
ok      github.com/docker/distribution/manifest/manifestlist    0.008s
ok      github.com/docker/distribution/manifest/manifestlist/compat     0.007s
ok      github.com/docker/distribution/manifest/ocischema       0.008s
ok      github.com/docker/distribution/manifest/schema1 0.009s
ok      github.com/docker/distribution/manifest/schema2 0.008s
ok      github.com/docker/distribution/notifications    3.095s
ok      github.com/docker/distribution/reference        0.011s
ok      github.com/docker/distribution/registry 28.598s
ok      github.com/docker/distribution/registry/api/errcode     0.007s
ok      github.com/docker/distribution/registry/api/urls        0.021s
ok      github.com/docker/distribution/registry/api/v2  0.406s
ok      github.com/docker/distribution/registry/auth/silly      0.007s
ok      github.com/docker/distribution/registry/auth/token      0.021s
ok      github.com/docker/distribution/registry/bbm     1.612s
ok      github.com/docker/distribution/registry/bbm/metrics     0.017s
ok      github.com/docker/distribution/registry/client  0.037s
ok      github.com/docker/distribution/registry/client/auth     0.025s
ok      github.com/docker/distribution/registry/client/auth/challenge   0.005s
ok      github.com/docker/distribution/registry/datastore       0.651s
ok      github.com/docker/distribution/registry/datastore/metrics       0.014s
?       github.com/docker/distribution/registry/datastore/migrations    [no test files]
ok      github.com/docker/distribution/registry/datastore/models        0.004s
ok      github.com/docker/distribution/registry/gc      0.013s
ok      github.com/docker/distribution/registry/gc/internal/metrics     0.016s
ok      github.com/docker/distribution/registry/gc/worker       0.066s
ok      github.com/docker/distribution/registry/handlers        36.085s
ok      github.com/docker/distribution/registry/internal/metrics/redis  0.008s
ok      github.com/docker/distribution/registry/internal/redis  0.006s
ok      github.com/docker/distribution/registry/storage 25.740s
ok      github.com/docker/distribution/registry/storage/cache   0.007s
ok      github.com/docker/distribution/registry/storage/cache/memory    0.008s
?       github.com/docker/distribution/registry/storage/cache/redis     [no test files]
ok      github.com/docker/distribution/registry/storage/driver  0.004s
ok      github.com/docker/distribution/registry/storage/driver/azure    0.011s
ok      github.com/docker/distribution/registry/storage/driver/azure/common     0.004s
--- FAIL: TestRegulatorEnterExit (0.00s)
    regulator_test.go:67:
                Error Trace:    /build/source/registry/storage/driver/base/regulator_test.go:67
                Error:          Not equal:
                                expected: int(500)
                                actual  : uint64(0x1f4)
                Test:           TestRegulatorEnterExit
                Messages:       r.available
FAIL
FAIL    github.com/docker/distribution/registry/storage/driver/base     0.008s
FAIL
```
