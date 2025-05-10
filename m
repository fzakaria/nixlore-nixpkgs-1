From: "Neuro-NX" <Neuro-NX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xnviewmp: seg fault crash when playing a video
Date: Sat, 10 May 2025 23:08:33 +0000
Message-ID: <406005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406005
X-GitHub-Login: Neuro-NX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

When a video is opened with the internal video player, the application crashes due to a "segmentation fault" with errors that it cannot load the `libva` library files.

### Steps to reproduce

1. Run `xnviewmp` from the terminal (in order to see error output)
2. Select a video from within the browser
3. Once selected, then `Right click > Open`
4. Application should crash (segmentation fault) with errors

### Expected behaviour

Video should playback in internal video player without crash.

### Screenshots

_No response_

### Relevant log output

```console
#MDK SDK : failed to load libva.so.2, try libva.so.1

#MDK SDK : failed to load libva.so.1

/nix/store/v8slvzhkg75r62ypxw5qrzjzzmbqyr5f-xnviewmp-wrapped-1.8.8-extracted/usr/bin//xnviewmp: line 5: 10010 Segmentation fault      (core dumped) "$usr/XnView/XnView" "$@"
```

### Additional context

#### Fix for bug:
I resolved the issue **locally** by adding the nix store path for pkg `libva-2*` to `LD_LIBRARY_PATH`.

Like this:

```
LD_LIBRARY_PATH=/nix/store/fkyyn9gfaiy84qv3n4lmnfhw10w1rizx-libva-2.22.0/lib/:$LD_LIBRARY_PATH xnviewmp
```

But this is not a proper fix. The derivation would instead need to include this as a "fixup" maybe, but not sure how to do it.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.26, NixOS, 25.05 (Warbler), 25.05.20250508.dda3dcd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/1yvl4w6xbqz33m5xffwy8811lad2gqw4-source`

### Notify maintainers

@oddlama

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
GitHub: https://github.com/NixOS/nixpkgs/issues/406005
