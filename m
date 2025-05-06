From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: firefox: Screen recording permission requires granting bash the same permission
Date: Tue, 06 May 2025 23:09:53 +0000
Message-ID: <404782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404782
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

The problem is that the wrapper uses makeWrapper, not makeBinaryWrapper. I've tested with binary and it works, draft patch here: https://github.com/NixOS/nixpkgs/pull/404775

Sadly, makeBinaryWrapper doesn't support some features of makeWrapper, namely `--run` used for native messaging hosts. This will have to be implemented first in the wrapper itself.

### Steps to reproduce

Try to share screen using Darwin Firefox build in a webapp like Google Meet. It will complain about permissions. Adding Firefox to the allowed apps won't work and you'll have to also enable the same permission for `bash` that is wrapping the original binary when wrapped derivation is used.

Another workaround is, probably, using `firefox-unwrapped`, but this has its own problems (e.g. `MOZ_*` variables are not set which fix issues with Home Manager generated profiles; plus obviously any other functionality the wrapper provides won't work).

### Expected behaviour

Screen sharing requires only permissions for Firefox app itself, not `bash` too.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.4.0, macOS 15.4.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/9239biv46qmqym6njxxzx9d8c957208x-source`
```

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/404782
