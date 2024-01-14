From: "anpin" <anpin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [BUG] buildDotnetModule fails to publish with `-p:PublishAot=true`
Date: Sun, 14 Jan 2024 12:04:12 +0000
Message-ID: <280923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280923
X-GitHub-Login: anpin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
If a dotnet project contains `<PublishAot>true</PublishAot>` `dotnetInstallHook` fails with
 ```
  jitinterface_x64.so: cannot open shared object file: No such file or directory
  libjitinterface_x64.so: cannot open shared object file: No such file or directory
  jitinterface_x64: cannot open shared object file: No such file or directory
  libjitinterface_x64: cannot open shared object file: No such file or directory
```### Steps To Reproduce
 ```nix build github:anpin/dotnet-aot-on-nix#noFix```
### Expected behavior
Build succeeds

### Additional context
The libraries required for publishing are distributed via `microsoft.netcore.app.crossgen2.linux-x64` and `runtime.linux-x64.microsoft.dotnet.ilcompiler` (at least for the `x86_64-linux`), so adding these paths to `LD_LIBRARY_PATH` resolves the issue. You can run  ```nix build github:anpin/dotnet-aot-on-nix``` which would include following snippet. However the build would fail anyway due to the upstream issue which can be reproduced on other linux distributions https://github.com/dotnet/sdk/issues/37995
```
  postConfigure = ''
    TOOLS="$HOME/.nuget/packages/microsoft.netcore.app.crossgen2.linux-x64/8.0.0/tools/"
    TOOLS="$TOOLS:$HOME/.nuget/packages/runtime.linux-x64.microsoft.dotnet.ilcompiler/8.0.0/tools/"
    export LD_LIBRARY_PATH="$LDLIBRARY_PATH:$TOOLS"
  '';
```
### Notify maintainers
@NixOS/dotnet

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.8, NixOS, 24.05 (Uakari), 24.05.20231227.d97b439`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(a): `"nixpkgs"`
 - channels(root): `"nixos"`
 - nixpkgs: `/home/a/.nix-defexpr/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/280923
