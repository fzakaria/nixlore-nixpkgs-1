From: "dmivankov" <dmivankov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] intel-npu-driver: init at 1.26.0
Date: Thu, 21 Aug 2025 13:35:55 +0000
Message-ID: <382756.c3210635584@nixpkgs.nixlore.dev>
In-Reply-To: <382756@nixpkgs.nixlore.dev>
References: <382756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382756#issuecomment-3210635584
X-GitHub-Login: dmivankov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just as a datapoint, on 25.05 I managed to run validation without applying the module

```console
$ LD_LIBRARY_PATH="$(nix-build -A intel-npu-driver.out)/lib" "$(nix-build -A intel-npu-driver.validation)/bin/npu-umd-test"

...
[ RUN      ] Umd.ConfigurationCheck
/build/source/validation/umd-test/umd_test.cpp:201: Failure
Expected: (config.size()) > (0), actual: 0 vs 0
Missed configuration file.
Test scope is reduced.
Provide valid configurtion file, use:
npu-umd-test -c/--config [CONFIGURATION_PATH]

[  FAILED  ] Umd.ConfigurationCheck (0 ms)
...
[ DISABLED ] MemoryExecution.DISABLED_CopyingFromUnpinnedHostMemoryShouldBeAllowed
...
```
all other tests are either passing or skipped

And for kmd
```console
$ LD_LIBRARY_PATH="$(nix-build -A intel-npu-driver.out)/lib" sudo "$(nix-build -A intel-npu-driver.validation)/bin/npu-kmd-test"

...
[ RUN      ] Device.ResetComputeEngine
/build/source/validation/kmd-test/test_device.cpp:118: Failure
Expected equality of these values:
  write_debugfs_file("reset_engine", 0)
    Which is: 19
  0

[  FAILED  ] Device.ResetComputeEngine (3 ms)
[ DISABLED ] Device.DISABLED_ResetInvalidEngine
...
[ DISABLED ] UapiMem.DISABLED_BoClosedDuringCreate
...
```
and all other passing
