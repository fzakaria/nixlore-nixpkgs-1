From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ryujinx hangs intermittently during testing
Date: Tue, 09 Jul 2024 14:07:42 +0000
Message-ID: <325857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325857
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build ryujinx

### Build log

This is where the build appeared to hang:
```
  Passed Bic_64bit(31,1,2,9223372036854775807UL,9223372036854775808UL,2,32) [2 ms]
  Passed Bic_64bit(uint.MinValue,31,31,ulong.MinValue,ulong.MinValue,1,uint.MinValue) [2 ms]
  Passed Bic_64bit(31,31,2,9223372036854775808UL,ulong.MaxValue,uint.MinValue,63) [3 ms]
  Passed Bic_64bit(31,1,31,ulong.MaxValue,9223372036854775807UL,uint.MinValue,uint.MinValue) [2 ms]
  Passed Bic_64bit(uint.MinValue,31,2,ulong.MinValue,9223372036854775807UL,3,32) [2 ms]
  Passed Bic_64bit(31,31,31,ulong.MinValue,ulong.MinValue,2,63) [2 ms]
  Passed Bic_64bit(31,31,31,9223372036854775807UL,ulong.MaxValue,3,31) [2 ms]
  Passed Bic_64bit(31,1,31,9223372036854775807UL,9223372036854775808UL,1,uint.MinValue) [2 ms]
  Passed Bic_64bit(uint.MinValue,31,31,9223372036854775808UL,9223372036854775807UL,2,31) [3 ms]
  Passed Bic_64bit(uint.MinValue,31,31,9223372036854775808UL,ulong.MinValue,1,31) [2 ms]
  Passed Bic_64bit(uint.MinValue,1,2,9223372036854775808UL,ulong.MaxValue,2,32) [2 ms]
  Passed Bic_64bit(31,1,31,ulong.MaxValue,ulong.MinValue,3,31) [2 ms]
  Passed Bic_64bit(31,1,31,ulong.MaxValue,9223372036854775808UL,3,63) [2 ms]
  Passed Bic_64bit(uint.MinValue,31,31,ulong.MaxValue,9223372036854775807UL,2,31) [2 ms]
  Passed Bics_32bit(uint.MinValue,31,2,2147483647,uint.MinValue,uint.MinValue,16) [3 ms]
  Passed Bics_32bit(uint.MinValue,1,31,uint.MinValue,uint.MaxValue,2,uint.MinValue) [3 ms]
```
These processes were running under nix-daemon:
```
           │ │ ├─1826276 bash -e /nix/store/v6x3cs394jgqfbi0a42pam708flxaphh-default-builder.sh
           │ │ ├─1869721 dotnet test src/Ryujinx.Tests/Ryujinx.Tests.csproj -maxcpucount:1 -p:ContinuousIntegrationBuild=true -p:Deterministic=true --configuration Release --no-buil>
           │ │ ├─1870378 dotnet exec /nix/store/b6p63lq7xgqpk9afx5rxbdbkk9aghbkr-dotnet-sdk-8.0.301/sdk/8.0.301/vstest.console.dll --settings:/build/source/src/Ryujinx.Tests/.runset>
           │ │ └─1870572 /nix/store/b6p63lq7xgqpk9afx5rxbdbkk9aghbkr-dotnet-sdk-8.0.301/dotnet exec --runtimeconfig /build/source/src/Ryujinx.Tests/bin/Release/net8.0/linux-x64/Ryuj>
```
### Additional context

I killed the latter process at this point, resulting in:
```
The active test run was aborted. Reason: Test host process crashed
```
This has happened multiple times for me.  I estimate something like 5/10.

I'll try to gather more info about what it's doing when it's hung.

### Notify maintainers

@06kellyjac @artemist

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.8, NixOS, 24.11 (Vicuna), 24.11.20240708.aaebd24`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.4`
 - channels(david): `"servers-22.11"`
 - channels(root): `""`
 - nixpkgs: `not found`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/325857
