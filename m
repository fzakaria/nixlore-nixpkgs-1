From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux: enable CONFIG_SND_HDA_CODEC_CS8409
Date: Sun, 30 Jun 2024 07:20:13 +0000
Message-ID: <322968.rc1660089610@nixpkgs.nixlore.dev>
In-Reply-To: <322968.patch.14d51d6ebc40@nixpkgs.nixlore.dev>
References: <322968@nixpkgs.nixlore.dev> <322968.patch.14d51d6ebc40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322968#discussion_r1660089610
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -511,6 +511,7 @@ let
>        # Support configuring jack functions via fw mechanism at boot
>        SND_HDA_PATCH_LOADER = yes;
>        SND_HDA_CODEC_CA0132_DSP = whenOlder "5.7" yes; # Enable DSP firmware loading on Creative Soundblaster Z/Zx/ZxR/Recon
> +      SND_HDA_CODEC_CS8409 = module; # Cirrus Logic HDA Bridge CS8409

I am still waiting for the build to finish but so far it looks like at least some of the  hardened kernel likes this option:

```
┃    ┌─ ⚠ linux-config-5.4.277 failed with exit code 1 after ⏱ 25s in buildPhase
┃ ┌─ ⏸ linux-hardened-5.4.277
┃ │  ┌─ ⚠ linux-config-5.10.218 failed with exit code 1 after ⏱ 23s in buildPhase
┃ ├─ ⏸ linux-hardened-5.10.218
┃ │  ┌─ ⚠ linux-config-4.19.315 failed with exit code 1 after ⏱ 19s in buildPhase
┃ ├─ ⏸ linux-hardened-4.19.315
┃ │  ┌─ ✔ linux-config-6.9.7 ⏱ 41s
┃ ├─ ⏵ linux-libre-6.9.7 (buildPhase) ⏱ 1h1m18s
┃ │  ┌─ ✔ linux-config-6.9.7 ⏱ 41s
┃ ├─ ⏵ linux-lqx-6.9.7 (buildPhase) ⏱ 1h1m20s
┃ ├─ ⏵ linux-zen-6.9.7 (buildPhase) ⏱ 1h1m43s
┃ ├─ ⏵ linux-hardened-6.8.11 (buildPhase) ⏱ 1h2m1s
┃ ├─ ⏵ linux-xanmod-6.6.33 (buildPhase) ⏱ 1h2m1s
┃ ├─ ⏵ linux-xanmod-6.9.4 (buildPhase) ⏱ 1h2m1s
┃ ├─ ⏵ linux-hardened-6.9.2 (buildPhase) ⏱ 1h2m1s
┃ ├─ ⏵ linux-6.9.7 (buildPhase) ⏱ 1h2m1s
┃ ├─ ⏵ linux-libre-6.6.36 (buildPhase) ⏱ 1h2m1s
┃ ├─ ⏵ linux-6.6.36 (buildPhase) ⏱ 1h2m1s
┃ ├─ ⏵ linux-hardened-6.1.92 (buildPhase) ⏱ 1h2m2s
┃ ├─ ⏵ linux-hardened-6.6.32 (buildPhase) ⏱ 1h2m2s
```

```
CHOICE: 1-3?, ANSWER:
GOT:
GOT: *
GOT: * Kernel Testing and Coverage
GOT: *
GOT: *
GOT: * KUnit - Enable support for unit tests
GOT: *
QUESTION: KUnit - Enable support for unit tests, NAME: KUNIT, ALTS: N/m/y/?, ANSWER: n
GOT: n
QUESTION: Notifier error injection, NAME: NOTIFIER_ERROR_INJECTION, ALTS: N/m/y/?, ANSWER: n
GOT: n
QUESTION: Fault-injections of functions, NAME: FUNCTION_ERROR_INJECTION, ALTS: N/y/?, ANSWER:
GOT:
QUESTION: Fault-injection framework, NAME: FAULT_INJECTION, ALTS: N/y/?, ANSWER:
GOT:
QUESTION: Code coverage for fuzzing, NAME: KCOV, ALTS: N/y/?, ANSWER:
GOT:
GOT: *
GOT: * Runtime Testing
GOT: *
QUESTION: Runtime Testing, NAME: RUNTIME_TESTING_MENU, ALTS: N/y/?, ANSWER: n
GOT: n
QUESTION: Memtest, NAME: MEMTEST, ALTS: Y/n/?, ANSWER: y
GOT: y
QUESTION: Microsoft Hyper-V driver testing, NAME: HYPERV_TESTING, ALTS: N/y/?, ANSWER:
GOT:
GOT: #
GOT: # configuration written to .config
GOT: #
GOT: make: Leaving directory '/build/linux-5.10.218'
warning: unused option: CFI_CLANG
warning: unused option: CONFIG_LDISC_AUTOLOAD
warning: unused option: DEBUG_INFO_BTF
warning: unused option: INET_DIAG_DESTROY
warning: unused option: INET_MPTCP_DIAG
warning: unused option: INET_RAW_DIAG
warning: unused option: INET_TCP_DIAG
warning: unused option: INET_UDP_DIAG
warning: unused option: IOMMU_DEFAULT_DMA_LAZY
warning: unused option: IOMMU_DEFAULT_DMA_STRICT
warning: unused option: IO_STRICT_DEVMEM
warning: unused option: POWER_RESET_GPIO
warning: unused option: POWER_RESET_GPIO_RESTART
warning: unused option: SECURITY_WRITABLE_HOOKS
error: unused option: SND_HDA_CODEC_CS8409
warning: unused option: UBSAN_LOCAL_BOUNDS
```

You should be able to reproduce this by building:

```
nix-build -A linuxKernel.packages.linux_5_10_hardened.kernel
```
