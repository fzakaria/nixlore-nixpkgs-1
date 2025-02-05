From: "jgresty" <jgresty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildGoModule: support building shared libraries
Date: Wed, 05 Feb 2025 22:35:51 +0000
Message-ID: <379710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379710
X-GitHub-Login: jgresty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies for not using a template but this doesn't feel like a bug and there isn't one for feature requests.

### Nixpkgs version

- Unstable (25.05)

### Describe the feature

Currently `buildGoModule` always runs `go install` in the build phase. This is fine for the default build mode where the output is an executable, however it does not work for most other build modes: https://pkg.go.dev/cmd/go#hdr-Build_modes

For my case I am trying to build a wasm module, which needs `GOFLAGS = [ "-buildmode=c-archive" ]`, however passing this flag results in the error
```
go: no install location for directory /build/main outside GOPATH
```
since shared libraries cannot be installed in the go path.

Changing the `install` command to `build` in the current buildPhase then changing where the compiled file is found in the installPhase works for this use case. I do not believe this would cause a regression in the default build mode so could be used by default.

### Steps to reproduce

Pass `GOFLAGS = [ "-buildmode=c-shared" ];` into `buildGoModule`.

### Expected behaviour

A shared library is produced in the output.


### Notify maintainers

Sorry I do not know who maintains this so tagging the last person to touch it: @katexochen
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)



### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/379710
