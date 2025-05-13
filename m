From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/direnv: `loadInNixShell` prevents loading direnv in wrapped packages' subshells (Ranger)
Date: Tue, 13 May 2025 06:46:01 +0000
Message-ID: <406683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406683
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

https://github.com/NixOS/nixpkgs/blob/d89fc19e405cb2d55ce7cc114356846a0ee5e956/nixos/modules/programs/direnv.nix#L105
Checking whether PATH contains direct `/nix/store/...` entries isn't specific enough: executables wrapped with `makeWrapper` (Ranger) or by other means[^1] also have those entries in the PATH, and thus subshells, spawned in them, don't have Direnv hooked.

[^1]: Was about to mention Emacs, but it only extends `exec-path`, and it's me who's syncing PATH to it, so that Rust-analyzer could use Clippy, when both are added to `emacs.pkgs.withPackages`.

### Steps to reproduce

1.
```nix
{
  programs.direnv = {
    enable = true;
    loadInNixShell = false;
  };
}
```
2. Run Ranger.
3. Press `S` to enter your current shell (or a different one, with `:shell SHELL_EXECUTABLE`).
4. No Direnv :wires:

### Expected behaviour

The check should be more specific. Bash has a good one, but that won't prevent Direnv from loading in `nix3-shell`

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.26, NixOS, 25.05 (Warbler), 25.05.20250508.dda3dcd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/1yvl4w6xbqz33m5xffwy8811lad2gqw4-source`



### Notify maintainers

@Gerg-L 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/406683
