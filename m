From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildDotnetModule: cannot set argument `installPath` relative to `$out`
Date: Sat, 28 Dec 2024 22:13:47 +0000
Message-ID: <368936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368936
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

The default value of the `installPath` argument to the `buildDotnetModule` function is `$out/lib/${pname}`. While the default value seems good, if you manually set it to `$out/lib/${pname}`, it will actually be interpreted as `/build/source/$out/lib/${pname}`, and the `$out` here is literal (it is a dir with a literal dollar sign in its name). This prevents setting anything relative to `$out` as `installPath`.

## Steps To Reproduce

Steps to reproduce the behavior:

Take this hello world example (the `postInstall` line is for debugging purpose):
```nix
{
  fetchFromGitHub,
  buildDotnetModule,
  dotnetCorePackages,
} :

buildDotnetModule rec {
  pname = "hello-dotnet";
  version = "0.0.10";
  src = fetchFromGitHub {
    owner = "ofenloch";
    repo = "hello-world";
    rev = version;
    hash = "sha256-tjTeTxwBHIoaA41JplbEVgowiEgPslFVyDdEKkRjnY8=";
  };
  nugetDeps = ./deps.json;
  projectFile = "hello-world.csproj";
  dotnetInstallFlags = [ "-p:PublishSingleFile=false" ];
  executables = [ "hello-world" ];
  dotnet-runtime = dotnetCorePackages.runtime_6_0;
  postInstall = "ls";
  installPath = "$out/lib/${pname}"; # comment out this
}
```
If you comment out the `installPath` setting, it builds the package fine. The result structure is this:
```console
$ tree result
result
├── bin
│   └── hello-world
└── lib
    └── hello-dotnet
        ├── hello-world
        ├── hello-world.deps.json
        ├── hello-world.dll
        ├── hello-world.pdb
        ├── hello-world.runtimeconfig.json
        ├── library.dll
        ├── library.pdb
        └── NLog.dll

4 directories, 9 files
```
However, if you set `installPath`, the result is like this:
```console
$ tree result
result
└── bin
    └── hello-world

2 directories, 1 file
```
The files that should be installed in `$out/lib/${pname}` are not there. You can see from the build log that it is actually installed in a directory literally called `$out`:
```console
Running phase: installPhase
Executing dotnetInstallHook
  hello-world -> /build/source/$out/lib/hello-dotnet/
'$out'          bin                  hello-world.sln   obj       test
 Dockerfile   data                   lib               scripts
 README.md    hello-world.csproj   nuget.config      src
Finished dotnetInstallHook
```
## Expected behavior

Setting `installPath = "$out/lib/${pname}";` shouldn't change the result of the build.

## Screenshots

## Additional context

## Metadata

## Notify maintainers

@NixOS/dotnet

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/368936
