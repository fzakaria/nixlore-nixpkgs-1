From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: github-runner: can't persistently store runner files
Date: Wed, 27 Dec 2023 22:12:10 +0000
Message-ID: <277188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277188
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Goal
Our GitHub Actions workflow is designed to build a website on our server and deploy it. However we're unsure about the deployment phase on NixOS.

### What we've tried
Previously the workflow copied the built files into a directory that is served by the webserver, but on NixOS this results in a read-only filesystem error due to strong sandboxing.
We've tried symlinking the build folder, but this only works until the service/server restarts, because the working directory will be cleared when the runner service starts up.

### Potential solutions
Add an option to the github-runner module
- to disable cleaning the working directory on startup
- for specifying paths that are not read-only (if possible)
- that allows running a specified shell script or systemd service after the runner has finished

### Additional context
More details about [our configuration](https://discourse.nixos.org/t/github-runners-cp-read-only-filesystem/36513)

### Notify maintainers

@veehaitch @newAM @thomasjm

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 6.1.21, NixOS, 24.05 (Uakari), 24.05.20231217.91a0070`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11.1115.5de0b32be6e8"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/277188
