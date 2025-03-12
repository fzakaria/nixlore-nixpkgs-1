From: "ngkz" <ngkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: build-support, nuget-to-json: `--netrc` passed to curl and no .netrc in $HOME causing fetch-deps failure
Date: Wed, 12 Mar 2025 11:25:39 +0000
Message-ID: <389194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389194
X-GitHub-Login: ngkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

`.passthru.fetch-deps` of buildDotnetModule output suddenly started failing silently.
I debugged it with `set -x`  and found the cause of the problem is curl invocation with `--netrc` failed because no `~/.netrc`.

see below lines of code in fetch-deps:
```
  17   │ HOME=$TMPDIR/home
  18   │ mkdir "$HOME"
```
and below lines of code in nuget-to-json:
```
  40   │     base_address=$(
  41   │         curl --compressed --netrc -fsL "$index" |
  42   │             jq -r '.resources[] | select(."@type" == "PackageBaseAddress/3.0.0")."@id"'
  43   │     )
```

when I add `-v` to curl invocation I got this error:
```
++ curl -v --compressed --netrc -fsL https://api.nuget.org/v3/index.json
++ jq -r '.resources[] | select(."@type" == "PackageBaseAddress/3.0.0")."@id"'
* .netrc error: no such file
* closing connection #-1
```

removing `--netrc` fixed the problem. why is `--netrc` there?



### Steps to reproduce

"$(nix build --no-link --print-out-paths &lt;PACKAGE&gt;.passthru.fetch-deps)" &lt;DEPS&gt;.json

### Expected behaviour

fetch-deps works

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.81, NixOS, 24.11 (Vicuna), 24.11.20250308.52e3095`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/lhij9r4dh4cqd3bjln2g0mgxi0vr08fn-source`

### Notify maintainers


---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/389194
