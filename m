From: "osnyx" <osnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gitlab-container-registry (broken tests)
Date: Mon, 03 Feb 2025 11:05:14 +0000
Message-ID: <379071.c2630630060@nixpkgs.nixlore.dev>
In-Reply-To: <379071@nixpkgs.nixlore.dev>
References: <379071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379071#issuecomment-2630630060
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried building the package from its latest commit on master 1718b3e6715a4406aaae141cf73a77a664670872, but that failed the same way.

As I am not too familiar with the go ecosystem and community structures: In case we want to report this to upstream, is this something for https://gitlab.com/gitlab-org/container-registry or for the `https://github.com/docker/distribution/registry/storage/driver/azure` package https://github.com/distribution/distribution ?

```
ok      github.com/docker/distribution/registry/storage/cache/memory    0.007s
?       github.com/docker/distribution/registry/storage/cache/redis     [no test files]
ok      github.com/docker/distribution/registry/storage/driver  0.004s
--- FAIL: TestAzureDriver_parseParameters_Bool (0.00s)
panic: runtime error: invalid memory address or nil pointer dereference [recovered]
        panic: runtime error: invalid memory address or nil pointer dereference
[signal SIGSEGV: segmentation violation code=0x1 addr=0x0 pc=0xbf84c2]

goroutine 95 [running]:
testing.tRunner.func1.2({0xf0bd20, 0x194b020})
        /nix/store/0b6vsy4fa4i4qpk1011hi6251nwdg5y8-go-1.23.4/share/go/src/testing/testing.go:1632 +0x230
testing.tRunner.func1()
        /nix/store/0b6vsy4fa4i4qpk1011hi6251nwdg5y8-go-1.23.4/share/go/src/testing/testing.go:1635 +0x35e
panic({0xf0bd20?, 0x194b020?})
        /nix/store/0b6vsy4fa4i4qpk1011hi6251nwdg5y8-go-1.23.4/share/go/src/runtime/panic.go:785 +0x132
github.com/docker/distribution/registry/storage/driver/internal/testutil.TestBoolValue(0xc000408b60, {{0xeabfa0, 0x18fed48}, 0x0, 0x0, 0x0, 0x0, {0x1085a4e, 0x14}, {0x1085a8a, ...}, ...})
        /build/source/registry/storage/driver/internal/testutil/testutil.go:37 +0x102
github.com/docker/distribution/registry/storage/driver/internal/testutil.AssertByDefaultType(0x604?, {{0xeabfa0, 0x18fed48}, 0x0, 0x0, 0x0, 0x0, {0x1085a4e, 0x14}, {0x1085a8a, ...}, ...})
        /build/source/registry/storage/driver/internal/testutil/testutil.go:25 +0xe5
github.com/docker/distribution/registry/storage/driver/azure.TestAzureDriver_parseParameters_Bool(0xc000408b60)
        /build/source/registry/storage/driver/azure/azure_test.go:558 +0x1bb
testing.tRunner(0xc000408b60, 0x10d8f40)
        /nix/store/0b6vsy4fa4i4qpk1011hi6251nwdg5y8-go-1.23.4/share/go/src/testing/testing.go:1690 +0xf4
created by testing.(*T).Run in goroutine 1
        /nix/store/0b6vsy4fa4i4qpk1011hi6251nwdg5y8-go-1.23.4/share/go/src/testing/testing.go:1743 +0x390
FAIL    github.com/docker/distribution/registry/storage/driver/azure    0.015s
FAIL
```
