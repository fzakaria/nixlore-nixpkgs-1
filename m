From: "cromachina" <cromachina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: drawpile: Crash with Qt5, but not with Qt6
Date: Mon, 07 Apr 2025 18:08:15 +0000
Message-ID: <396876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396876
X-GitHub-Login: cromachina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

I encountered a crash with some functionality in Drawpile (2.2.2), which I reported here https://github.com/drawpile/Drawpile/issues/1473 and the maintainer showed that the crash call stacks referenced Qt5 libraries, which we thought may have been the incorrect Qt version. Technically, Drawpile should be to work with Qt5, however, the build instructions specify to install and build with Qt6: https://docs.drawpile.net/help/development/buildingfromsource.html#linux. Drawpile with Qt5 on Linux may not be regularly tested, but I think Qt6 is.

While the Drawpile maintainer was able fix the issue so that it would not crash with Qt5, this fix will probably not be available until the next release version (2.2.3). I think that we can fix the package for nixpkgs without having to wait for a new Drawpile release version, simply by using Qt6 instead, and at the same time the package would be more compliant with the build instructions.

I attempted to make modifications to the derivation to make Drawpile compile with Qt6, according to suggestions from the maintainer, however I ran into some issues when using the suggested ninja build (it seems to fail to find build.ninja just for the server component, but the client builds fine). I tried using the regular cmake preset, but it was very slow to compile, and I don't know how to specify job count automatically for cmake when the `configurePhase` attribute is set in the derivation. Even though part of the build failed, I was still able to test the built client with Qt6 and observe that the crash issue was "fixed" (in this manner).

Here are the changes I attempted to make, but I think the maintainers of this package will have better insight into how to structure this and make it build successfully:
[default.nix.tar.gz](https://github.com/user-attachments/files/19637027/default.nix.tar.gz)

### Steps to reproduce

This issue describes the crash with Qt5: https://github.com/drawpile/Drawpile/issues/1473

### Expected behaviour

No crash occurs when using Qt6.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.21, NixOS, 25.05 (Warbler), 25.05pre779115.42a1c966be22`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.13`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

### Notify maintainers

@fgaz 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/396876
