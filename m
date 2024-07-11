From: "C0Florent" <C0Florent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: `tplay` (missing ffprobe dependency)
Date: Thu, 11 Jul 2024 00:45:37 +0000
Message-ID: <326223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326223
X-GitHub-Login: C0Florent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Note

I think this is not actually a *build* failure, but it does make the package unusable without manually specifying an additional dependency.

### Steps To Reproduce

Steps to reproduce the behavior:
1. Try using the `tplay` package on a system without a pre-existing ffprobe installation (for example in a `nix-shell -p tplay`)
2. Run `tplay` on a local mp4 or png file

### Build log
```console
$ nix-shell -p tplay

[nix-shell:~]$ tplay ./somefile.mp4 
thread 'main' panicked at src/common/utils.rs:32:10:
Failed to extract fps from video. Is ffprobe installed?: Os { code: 2, kind: NotFound, message: "No such file or directory" }
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

[nix-shell:~]$
```
### Additional context

To try and solve the problem, I read the error message and tried to install ffprobe, so I searched for `ffprobe` in nix packages, and tried re-running with the first result `jellyfin-ffmpeg`: `nix-shell -p tplay jellyfin-ffmpeg`, and it worked fine.

So I hope the fix is trivial and can be done quickly. As I'm a newcomer to nix and NixOS, I prefer not to try and fix it myself, but i'll make sure to read the PR to hopefully by able to make such a simple fix myself next time

### Notify maintainers

@Demine0 @colemickens

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.35, NixOS, 24.05 (Uakari), 24.05.2062.fc07dc3bdf29`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/326223
