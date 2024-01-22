From: "loco-choco" <loco-choco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Generated Pangolin .cmake files fails to find Eigen
Date: Mon, 22 Jan 2024 23:14:14 +0000
Message-ID: <283026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283026
X-GitHub-Login: loco-choco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The packaged version of [pangolin] doesn't correctly find Eigen when its cmake files are called by a find_package.
### Steps To Reproduce
Steps to reproduce the behavior:
1. Have a CMakeList with a `find_package(Pangolin REQUIRED)` line
2. Run cmake
3. Observe cmake failing to find Eigen3::Eigen, even if yout derivation code has eigen on the buildInputs.

### Expected behavior
It was expected for eigen to be found automatically, like how it is doing for the other dependencies.

### Screenshots
- Screenshot of the output of cmake:
![Screenshot of the output of cmake](https://github.com/NixOS/nixpkgs/assets/58634087/13e290f5-183f-413c-a538-dc6d2b032baa)
- Screenshot of PangolinTargets.cmake from the pangolin package, where only the eigen dependency doesn't have the correct path:
![Screenshot of PangolinTargets.cmake from the pangolin package, where only the eigen dependency doesn't have the correct path](https://github.com/NixOS/nixpkgs/assets/58634087/b5c04d16-9aa1-4997-8b55-555be7370405)

### Additional context
I am trying to make a package of an old library called [SceneLib2/MonoSlam](https://github.com/hanmekim/SceneLib2/), and the only dependency that doesn't seem to be working correctly is Pangolin, because of that eigen problem on the screenshots. I tried to set eigen on either the nativeBuildInputs or buildInputs, but didn't see a change.

### Notify maintainers

@expipiplus1
### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
 - host os: `Linux 6.1.73, NixOS, 24.05 (Uakari), 24.05.20240117.842d9d8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc
[pangolin]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/pangolin/default.nix

---
GitHub: https://github.com/NixOS/nixpkgs/issues/283026
