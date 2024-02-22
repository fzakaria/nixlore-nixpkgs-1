From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [Tracking issue] CDI Support
Date: Thu, 22 Feb 2024 09:28:40 +0000
Message-ID: <290609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290609
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Background

- https://github.com/NixOS/nixpkgs/pull/284507 introduces [CDI](https://github.com/cncf-tags/container-device-interface) support in the form of `virtualisation.containers.cdi.{dynamic,static}` options;
- https://github.com/NixOS/nixpkgs/pull/290979 removes in favour a more modest and specific `hardware.nvidia-container-toolkit`; the alternative, designing a consistent generic interface, might be too time consuming;

### Tasks left

<...>

#### `exportReferencesGraph`

- [ ] Nvidia: unbreak: we're currently mounting incomplete closures; need to use `exportReferencesGraph`[^a][^b]

[^a]: https://github.com/NixOS/nixpkgs/pull/319772#issuecomment-2168054002
[^b]: https://github.com/NixOS/nixpkgs/pull/290979#issuecomment-2063864104

#### EGL

- [ ] Nvidia: unbreak EGL, https://github.com/NixOS/nixpkgs/issues/297537.

#### misc

- [x] Remove the generic interface and introduce an nvidia-specific interface (WIP in https://github.com/NixOS/nixpkgs/pull/290979).
- [x] Nvidia: Introduce options to mount FHS bin/lib paths in containers.
- [x] Nvidia: Only seems to work with podman, not with docker_25, https://github.com/NixOS/nixpkgs/issues/305312

- [ ] ...
  - [ ] Verify that Nixpkgs programs that expect `addDriverRunpath.driverLink` (`/run/opengl-driver/lib`) work out of the box

---
GitHub: https://github.com/NixOS/nixpkgs/issues/290609
