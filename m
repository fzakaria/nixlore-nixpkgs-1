From: "ruro" <ruro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildFHSEnv: PKG_CONFIG_PATH is not set properly
Date: Fri, 02 May 2025 05:15:47 +0000
Message-ID: <403540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403540
X-GitHub-Login: ruro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

By default, `buildFHSEnv` sets up the default search paths to closer emulate standard Linux. In the case of `pkg-config`, I think that this set up is incomplete.

### Steps to reproduce

Paste the following into `flake.nix`
```nix
{
  inputs.nixpkgs.url = "github:nixos/nixpkgs/91bf6dffa21c7709607c9fdbf9a6acb44e7a0a5d";

  outputs = { nixpkgs, ... }: {
      packages.x86_64-linux.default = nixpkgs.legacyPackages.x86_64-linux.buildFHSEnv {
        name = "repro";
        profile = ''
          set -v
          # Show all pkgconfig directories
          ls -A /*/*/pkgconfig/

          # Try to find liblzma
          pkg-config --variable=prefix liblzma

          # Try to find wayland-protocols
          pkg-config --variable=prefix wayland-protocols

          echo $PKG_CONFIG_PATH
          exit
        '';

        targetPkgs = pkgs: (with pkgs; [
          pkg-config
          wayland-protocols
          xz.dev
        ]);
    };
  };
}
```
and execute `nix run`. Observe the following output:
```
# Show all pkgconfig directories
ls -A /*/*/pkgconfig/
/usr/lib64/pkgconfig/:
liblzma.pc

/usr/lib/pkgconfig/:
liblzma.pc

/usr/share/pkgconfig/:
wayland-protocols.pc

# Try to find liblzma
pkg-config --variable=prefix liblzma
/nix/store/f1y260hq4xprz783bqwilirmnc8nlpvr-xz-5.8.1

# Try to find wayland-protocols
pkg-config --variable=prefix wayland-protocols
Package wayland-protocols was not found in the pkg-config search path.
Perhaps you should add the directory containing `wayland-protocols.pc'
to the PKG_CONFIG_PATH environment variable
No package 'wayland-protocols' found

echo $PKG_CONFIG_PATH
/usr/lib/pkgconfig
exit
```

### Expected behaviour

According to `man pkg-config` the default search directories on FHS systems are `/usr/lib/pkgconfig`, `/usr/share/pkgconfig`, `/usr/local/lib/pkgconfig` and `/usr/local/share/pkgconfig`. At the very least, `/usr/share/pkgconfig` should be added.

### Additional context

See https://github.com/NixOS/nixpkgs/blob/91bf6dffa21c7709607c9fdbf9a6acb44e7a0a5d/pkgs/build-support/build-fhsenv-bubblewrap/buildFHSEnv.nix#L123.

### System metadata

Not really applicable, but...

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.22, NixOS, 25.05 (Warbler), 25.05.20250409.f675531`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.1`
 - nixpkgs: `/nix/store/zd0x43g1jcav0xy0k6q9pdhy3bvif77n-source`

### Notify maintainers

Not sure, who are the official maintainers of `buildFHSEnv`, but @philiptaron is mentioned as the code owner of `/pkgs/build-support`.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/403540
