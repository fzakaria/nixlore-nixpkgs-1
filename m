From: "C0D3-M4513R" <C0D3-M4513R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: warp-terminal: Doesn't work on Wayland (defaults back to XWayland)
Date: Thu, 27 Mar 2025 10:18:43 +0000
Message-ID: <393675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393675
X-GitHub-Login: C0D3-M4513R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

Warp doesn't launch under Wayland (only XWayland)

### Steps to reproduce

Run: `nix-shell -p warp-terminal --run "WARP_ENABLE_WAYLAND=1 warp-terminal"`

### Expected behaviour

Warp Launches

### Screenshots

_No response_

### Relevant log output

```console
11:17:02 [INFO] Spawning terminal server process...
thread 'main' panicked at /home/runner/work/warp-internal/warp-internal/ui/src/windowing/winit/app.rs:169:14:
should be able to create event loop: Os(OsError { line: 81, file: "/home/runner/.cargo/git/checkouts/winit-3c8ffa8180ed95ae/dce1fa3/src/platform_impl/linux/wayland/event_loop/mod.rs", error: WaylandError(Connection(NoWaylandLib)) })
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
11:17:02 [INFO] Received empty message; assuming the connection has been closed.
```

### Additional context

Without `WARP_ENABLE_WAYLAND=1` Warp will launch, try to use wayland, fail and fall back to X11/XWayland.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.10, NixOS, 24.11 (Vicuna), 24.11.20250325.d02d88f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/i99indk3y6pc3sm0k1xx3nakm193lqzb-source`

### Notify maintainers

@emilytrau @imadnyc @DontEatOreo @johnrtitor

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
GitHub: https://github.com/NixOS/nixpkgs/issues/393675
