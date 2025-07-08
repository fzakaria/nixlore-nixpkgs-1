From: "felipeqq2" <felipeqq2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: strawberry: crash when selecting a file
Date: Tue, 08 Jul 2025 21:32:16 +0000
Message-ID: <423623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423623
X-GitHub-Login: felipeqq2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When trying to select a new file (via `Playlist>Add File...` or `Music>Open File...`), the application immediately crashes with `SIGTRAP`. No other logs are printed, even when running `strawberry --verbose`.

### Steps to reproduce

With Nixpkgs unstable (commit 1fd8bada0b6117e6c7eb54aad5813023eed37ccb):
- Run `nix run github:NixOS/nixpkgs/1fd8bada0b6117e6c7eb54aad5813023eed37ccb#strawberry`.
- Press `Playlist>Add File...` to open a file selection window.
- It crashes with the message `'nix run github:NixOS/nixpkgs/1f…' terminated by signal SIGTRAP (Trace or breakpoint trap)`

Note that using `nixos-25.05` (29e290002bfff26af1db6f64d070698019460302) also causes a crash.

With Nixpkgs stable `nixos-24.11` (commit 50ab793786d9de88ee30ec4e4c24fb4236fc2674):
- Run `nix run github:NixOS/nixpkgs/50ab793786d9de88ee30ec4e4c24fb4236fc2674#strawberry`.
- Press `Playlist>Add File...` to open a file selection window.
- A window opens to select a file. No crashes occur.

### Expected behaviour

A window opens to select a file.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.34, NixOS, 25.11 (Xantusia), 25.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/lwg3y2rf7bw6hjp7qda2vrd5142xh07x-source`


### Notify maintainers

@peterhoeg 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/423623
