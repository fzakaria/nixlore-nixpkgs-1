From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nexusmods-app-unfree
Date: Sat, 28 Jun 2025 10:17:01 +0000
Message-ID: <420121.c3015163852@nixpkgs.nixlore.dev>
In-Reply-To: <420121@nixpkgs.nixlore.dev>
References: <420121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420121#issuecomment-3015163852
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked into this yesterday with @corngood's help ([matrix thread](https://matrix.to/#/!bxVOQwsVoHhZcmNDGw:nixos.org/$yLRoaxKA0yQ4x_io0s7UkaMpoAS6Gr6ql2UkFAKC-SQ?via=nixos.org&via=matrix.org&via=nixos.dev)).

The build _randomly_ fails on occasion, so once you have a successful build locally or in a remote binary cache you won't notice this.

Note that unfree packages are not built by hydra, which is why you're more likely to notice the issue with the unfree package. The issue still applies to the free variant, which we can see from the hydra job linked above in the issue, you just won't notice if there's a cached build available.

---

> `No test matches the given testcase filter`

This is expected output, and is also seen in successful build logs. It's unrelated to this issue.

---

I was able to reproduce the issue after a few rebuild attempts (e.g. `nix-build --check` or `nix build --rebuild`).

@corngood suggested adding `set -x`, which shows `dotnet test` is exiting non-zero. He also suggested adding `-v:diag` to increase dotnet's logging output. This produces a much larger log, and appears to show part of the test tooling crashed:

```log
Starting test execution, please wait...
A total of 1 test files matched the specified pattern.
[xUnit.net 00:00:00.00] xUnit.net VSTest Adapter v2.8.2+699d445a1a (64-bit .NET 9.0.6)
[xUnit.net 00:00:00.11]   Discovering: NexusMods.Games.RedEngine.Tests
[xUnit.net 00:00:00.19]   Discovered:  NexusMods.Games.RedEngine.Tests
[xUnit.net 00:00:00.19]   Starting:    NexusMods.Games.RedEngine.Tests
  Passed NexusMods.Games.RedEngine.Tests.Cyberpunk2077SynchronizerTests.ContentIsIgnoredWhenSettingIsSet [102 ms]
  Passed NexusMods.Games.RedEngine.Tests.Cyberpunk2077DiagnosticTests.CyberpunkGameExposesPatternBasedDiagnostics [106 ms]
The active test run was aborted. Reason: Test host process crashed

Test Run Aborted.
Total tests: Unknown
     Passed: 2
 Total time: 2.3107 Seconds
  The "VSTestTask" task returned false but did not log an error. (TaskId:381)
Done executing task "VSTestTask" -- FAILED. (TaskId:381)
Done building target "_VSTestConsole" in project "NexusMods.Games.RedEngine.Tests.csproj" -- FAILED.: (TargetId:99)
Done executing task "CallTarget" -- FAILED. (TaskId:361)
Done building target "VSTest" in project "NexusMods.Games.RedEngine.Tests.csproj" -- FAILED.: (TargetId:98)
```

Here's the full log:
[v-diag-fail-1.log](https://files.catbox.moe/x73uiq.log)  

As well as logs for successful builds of the same derivation:  
[v-diag-success-1.log](https://files.catbox.moe/cg8tue.log)  
[v-diag-success-2.log](https://files.catbox.moe/ri87cd.log)  


Looking around, it seems similar errors can occur for a number of reasons. E.g. https://github.com/microsoft/vstest/issues/4376 was caused by running out of memory.

_If_ it turns out to be specific tests using a lot of RAM, we could consider disabling those tests.

---

CC upstream, just in case they have any ideas: @erri120 @Sewer56
