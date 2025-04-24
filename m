From: "branflakes2" <branflakes2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qt6: build failures on cross compile with mingw hosts due to libglvnd
Date: Thu, 24 Apr 2025 17:32:57 +0000
Message-ID: <401503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401503
X-GitHub-Login: branflakes2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

I'm still somewhat new nix, so apologies in advance if I've done anything wrong creating this issue. Not sure whether to mark this as a bug or build failure, or which package to tag this with as I think this is an issue with the qt-6 default.nix, and qt6, qt6.full, qt6.qtbase, etc don't show up in the nixpkgs search.

Somewhere along the way, either libglvnd became marked as incompatible with static hostSystems, or the mingw64 host became marked as static, causing cross compilation for qt6 apps to refuse evaluation for mingw hosts due to the inclusion of libglvnd. I believe libglvnd should be excluded for mingw hosts.

### Steps to reproduce

[Here](https://github.com/thomaslepoix/Qucs-RFlayout/tree/b5a423974cd9f3d420f843b9320c81079c926541) is a project which builds their mingw target successfully with their current `flake.lock`

1. Clone the above repo
2. `nix build .#qucsrflayoutMingw64Zip` builds successfully
3. `nix flake update`
4. `nix build .#qucsrflayoutMingw64Zip` fails.

I've also replicated this on my own project (where the build setup is more minimal), which I'm not able to share.

### Expected behaviour

builds for qt apps on mingw hosts are evaluated and build successfully

### Screenshots

_No response_

### Relevant log output

```console
Output of the failed nix build


error: Package ‘libglvnd-1.7.0’ in /nix/store/acs5llddyhmbdlg3aalniv12srixwhm3-source/pkgs/by-name/li/libglvnd/package.nix:94 is not available on the requested hostPlatform:
         hostPlatform.config = "x86_64-w64-mingw32"
         package.meta.platforms = [
           "i686-cygwin"
           "x86_64-cygwin"
           "x86_64-darwin"
           "aarch64-darwin"
           "i686-freebsd"
           "x86_64-freebsd"
           "aarch64-freebsd"
           "x86_64-solaris"
           "aarch64-linux"
           "armv5tel-linux"
           "armv6l-linux"
           "armv7a-linux"
           "armv7l-linux"
           "i686-linux"
           "loongarch64-linux"
           "m68k-linux"
           "microblaze-linux"
           "microblazeel-linux"
           "mips-linux"
           "mips64-linux"
           "mips64el-linux"
           "mipsel-linux"
           "powerpc64-linux"
           "powerpc64le-linux"
           "riscv32-linux"
           "riscv64-linux"
           "s390-linux"
           "s390x-linux"
           "x86_64-linux"
           "aarch64-netbsd"
           "armv6l-netbsd"
           "armv7a-netbsd"
           "armv7l-netbsd"
           "i686-netbsd"
           "m68k-netbsd"
           "mipsel-netbsd"
           "powerpc-netbsd"
           "riscv32-netbsd"
           "riscv64-netbsd"
           "x86_64-netbsd"
           "i686-openbsd"
           "x86_64-openbsd"
           "x86_64-redox"
         ]
         package.meta.badPlatforms = [
           {
             isStatic = true;
             parsed = { };
           }
         ]
       , refusing to evaluate.
```

### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.0-57-generic, Ubuntu, 22.04.5 LTS (Jammy Jellyfish), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.20.5`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/401503
