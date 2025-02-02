From: "nifoc" <nifoc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [24.11] gitlab: 17.7.1 -> 17.8.0
Date: Sun, 02 Feb 2025 21:48:00 +0000
Message-ID: <377301.c2629570817@nixpkgs.nixlore.dev>
In-Reply-To: <377301@nixpkgs.nixlore.dev>
References: <377301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377301#issuecomment-2629570817
X-GitHub-Login: nifoc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A container registry test seems to fail on `aarch64-linux`:

```
gitlab | --- FAIL: TestAzureDriver_parseParameters_Bool (0.00s)
gitlab | panic: runtime error: invalid memory address or nil pointer dereference [recovered]
gitlab |         panic: runtime error: invalid memory address or nil pointer dereference
gitlab | [signal SIGSEGV: segmentation violation code=0x1 addr=0x0 pc=0x758a54]
gitlab |
gitlab | goroutine 26 [running]:
gitlab | testing.tRunner.func1.2({0xa5d8e0, 0x1476280})
gitlab |         /nix/store/5vbb6n0fwyrls6myrhzlkv62nd8jdjiz-go-1.23.5/share/go/src/testing/testing.go:1632 +0x1bc
gitlab | testing.tRunner.func1()
gitlab |         /nix/store/5vbb6n0fwyrls6myrhzlkv62nd8jdjiz-go-1.23.5/share/go/src/testing/testing.go:1635 +0x334
gitlab | panic({0xa5d8e0?, 0x1476280?})
gitlab |         /nix/store/5vbb6n0fwyrls6myrhzlkv62nd8jdjiz-go-1.23.5/share/go/src/runtime/panic.go:785 +0x124
gitlab | github.com/docker/distribution/registry/storage/driver/internal/testutil.TestBoolValue(0x4000383380, {{0x9fdc80, 0x1429fa8}, 0x0, 0x0, 0x0, 0x0, {0xbd6d36, 0x14}, {0xbd6d72, ...}, ...})
gitlab |         /build/source/registry/storage/driver/internal/testutil/testutil.go:41 +0x114
gitlab | github.com/docker/distribution/registry/storage/driver/internal/testutil.AssertByDefaultType(0x4000383380, {{0x9fdc80, 0x1429fa8}, 0x0, 0x0, 0x0, 0x0, {0xbd6d36, 0x14}, {0xbd6d72, ...}, ...})
gitlab |         /build/source/registry/storage/driver/internal/testutil/testutil.go:27 +0x108
gitlab | github.com/docker/distribution/registry/storage/driver/azure.TestAzureDriver_parseParameters_Bool(0x4000383380)
gitlab |         /build/source/registry/storage/driver/azure/azure_test.go:321 +0x1b0
gitlab | testing.tRunner(0x4000383380, 0xc29a08)
gitlab |         /nix/store/5vbb6n0fwyrls6myrhzlkv62nd8jdjiz-go-1.23.5/share/go/src/testing/testing.go:1690 +0xe4
gitlab | created by testing.(*T).Run in goroutine 1
gitlab |         /nix/store/5vbb6n0fwyrls6myrhzlkv62nd8jdjiz-go-1.23.5/share/go/src/testing/testing.go:1743 +0x314
gitlab | FAIL    github.com/docker/distribution/registry/storage/driver/azure    0.021s
gitlab | FAIL
gitlab | error: builder for '/nix/store/yydq9178lppp9idq55rzkb3y2480l50p-gitlab-container-registry-4.15.2.drv' failed with exit code 1
gitlab | error: 1 dependencies of derivation '/nix/store/3rd44cz0lqxwikygasmsr0x173r44pw5-unit-script-docker-registry-garbage-collect-start.drv' failed to build
gitlab | error: 1 dependencies of derivation '/nix/store/2ivsclq3c1g0zyllbm93swhviy6w0fq0-unit-script-docker-registry-start.drv' failed to build
gitlab | error: 1 dependencies of derivation '/nix/store/clmd1wwaa5h56j4i446j4bn31i1ypcc3-unit-docker-registry-garbage-collect.service.drv' failed to build
gitlab | error: 1 dependencies of derivation '/nix/store/hkpm62v1i3ig79fivhsb91bqv04x74m9-system-units.drv' failed to build
gitlab | error: 1 dependencies of derivation '/nix/store/7vpm9s46anc7nfdpdxdnj8fhw2albrjm-etc.drv' failed to build
gitlab | error: 1 dependencies of derivation '/nix/store/nvwhh3nss6yj87prqbg1avgmn9i1xqq7-nixos-system-gitlab-24.11pre-git.drv' failed to build
```

[Fails on Hydra](https://hydra.nixos.org/build/287487595#tabs-buildsteps), too.
