From: "JonBoyleCoding" <JonBoyleCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rerun: Viewer not compiled with the "map_view" feature
Date: Mon, 09 Jun 2025 22:24:42 +0000
Message-ID: <415432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415432
X-GitHub-Login: JonBoyleCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When I install rerun straight from unstable (version 0.23.3) it appears to not be compiled with the map_view feature. I see the data has been received by the viewer, but it does not display. This is appearing in the log when I try to stream GeoPoints data:

```
[2025-06-09T22:10:25Z WARN  re_viewer::app] Found map-related archetype, but viewer was not compiled with the `map_view` feature.
```

I notice that map_view is in theory included in the build, but it's not working on multiple machines. So presumably this isn't getting forwarded correctly into the build. I cannot see why when looking briefly over the code. I tried manually overriding but as you can imagine made no difference.

https://github.com/NixOS/nixpkgs/blob/3e3afe5174c561dee0df6f2c2b2236990146329f/pkgs/by-name/re/rerun/package.nix#L30-L32

https://github.com/NixOS/nixpkgs/blob/3e3afe5174c561dee0df6f2c2b2236990146329f/pkgs/by-name/re/rerun/package.nix#L72-L89

### Steps to reproduce

Install rerun, and stream GeoPoints data.

### Expected behaviour

Geolocations displayed on a map in rerun viewer

### Screenshots

_No response_

### Relevant log output


`rerun --version`

```console
rerun-cli 0.23.3 (nasm native_viewer web_viewer) [rustc 1.86.0 (05f9846f8 2025-03-31) (built from a source tarball), LLVM 19.1.7] x86_64-unknown-linux-gnu
Video features: av1 default ffmpeg nasm serde
```

Log output when not working:

```console
[2025-06-09T22:10:25Z WARN  re_viewer::app] Found map-related archetype, but viewer was not compiled with the `map_view` feature.
```

### Additional context

_No response_

### System metadata

```  
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.30, NixOS, 25.05 (Warbler), 25.05.20250526.7848cd8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos-23.11"`
 - channels(jonathan): `"home-manager-22.11.tar.gz"`
 - nixpkgs: `/nix/store/2d4cws3k4ypb9kvln8qh8ikpd5j5r89l-source`
```

I use flakes to manage my system/home manager so channels do not show the actual versions I'm using.

### Notify maintainers

@SomeoneSerge @robwalt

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
GitHub: https://github.com/NixOS/nixpkgs/issues/415432
