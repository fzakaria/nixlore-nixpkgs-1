From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: spotify: attempts to update itself
Date: Mon, 05 May 2025 22:35:12 +0000
Message-ID: <404502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404502
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Currently spotify tries to update itself on launch, it's possible to stop this by running:
`chflags uchg ~"/Library/Application Support/Spotify/PersistentCache/Update"`

The problem is this cannot really be automated with a wrapper due to `makeShellWrapper` not working on macos >= 15.1 do to forcing application signing.

This could possibly be fixed with `darwin.autoSignDarwinBinariesHook` + `makeBinaryWrapper`. if `makeBinaryWrapper` supported `--run`

### Steps to reproduce

install a version of spotify older than the latest

### Expected behaviour

Spotify does not attempt to update itself

### Screenshots

![Image](https://github.com/user-attachments/assets/baa251f2-6be1-40c1-8d5e-7e3504691d88)

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

( i don't own a darwin machine )

### Are you using nix-darwin?

No, I am not using nix-darwin.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/404502
