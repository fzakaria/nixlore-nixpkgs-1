From: "Smaug123" <Smaug123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dotnet: fetch-deps permission denied when moving into Nix store
Date: Sun, 15 Sep 2024 08:22:38 +0000
Message-ID: <342007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342007
X-GitHub-Login: Smaug123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Some time in the last week, the passthru `fetch-deps` for NuGet has started doing this:

```
  Restored /private/tmp/tmp.GGeTvdwebS/v5y700rk8i6d4jk60aa2ydb45pn3l6lp-source/WoofWare.Myriad.Plugins/WoofWare.Myriad.Plugins.fsproj (in 147 ms).
  Restored /private/tmp/tmp.GGeTvdwebS/v5y700rk8i6d4jk60aa2ydb45pn3l6lp-source/ConsumePlugin/ConsumePlugin.fsproj (in 145 ms).
  Restored /private/tmp/tmp.GGeTvdwebS/v5y700rk8i6d4jk60aa2ydb45pn3l6lp-source/WoofWare.Myriad.Plugins.Attributes/WoofWare.Myriad.Plugins.Attributes.fsproj (in 145 ms).
  Restored /private/tmp/tmp.GGeTvdwebS/v5y700rk8i6d4jk60aa2ydb45pn3l6lp-source/WoofWare.Myriad.Plugins.Test/WoofWare.Myriad.Plugins.Test.fsproj (in 154 ms).
Finished dotnetConfigureHook
configurePhase completed in 1 minutes 3 seconds
fantomas 6.3.12 is available at https://api.nuget.org/v3-flatcontainer/fantomas/6.3.12/fantomas.6.3.12.nupkg, but was restored from null
fsharp-analyzers 0.27.0 is available at https://api.nuget.org/v3-flatcontainer/fsharp-analyzers/0.27.0/fsharp-analyzers.0.27.0.nupkg, but was restored from null
mv: replace '/nix/store/v5y700rk8i6d4jk60aa2ydb45pn3l6lp-source/nix/deps.nix', overriding mode 0444 (r--r--r--)? ^C
```

In my non-interactive pipelines, this was immediately fatal (https://github.com/Smaug123/WoofWare.Myriad/actions/runs/10866966813/job/30155191667). Nixpkgs revision 9bb1e7571aadf31ddb4af77fc64b2d59580f9a39 was fine; revision 01f064c99c792715054dc7a70e4c1626dbbec0c3 had the problem.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `git clone https://github.com/Smaug123/WoofWare.DotnetRuntimeLocator` and `git checkout a72db2a820fe92080018d623893a48a54f96038b`
2. `nix build .#default.passthru.fetch-deps && ./result`

### Expected behavior

The usual upgrade, resulting in a `deps.nix` file in in `/tmp`.

### Notify maintainers

@corngood 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.5.0, macOS 14.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/342007
