From: "silvanshade" <silvanshade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mold with libtbb version 2021.9.0 or older is unstable
Date: Thu, 04 Apr 2024 00:17:49 +0000
Message-ID: <301387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301387
X-GitHub-Login: silvanshade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The current `mold` package sometimes causes build failures due to instability (or warnings related to known instability).

### Steps To Reproduce

For example, trying to build `hyprland` with `mold` in the following fashion:

```nix
nixpkgs.overlays = [
  (_final: prev: {
    hyprland = prev.hyprland.override {
      stdenv = prev.useMoldLinker prev.llvmPackages.stdenv;
    };
  })
];
```

leads to the following output in `meson-log.txt`

```
mold: aborted
mold: mold with libtbb version 2021.9.0 or older is known to be unstable under heavy load. Your libtbb version is 2021.8. Please upgrade your libtbb library and try again.
mold: aborted
mold: mold with libtbb version 2021.9.0 or older is known to be unstable under heavy load. Your libtbb version is 2021.8. Please upgrade your libtbb library and try again.
/nix/store/84fxmapz4q1i6xjfsm7ml7g62i49r7wf-ccache-links-wrapper-4.9.1/bin/ld.mold: line 269:    53 Aborted                 (core dumped) /nix/store/b7hb6xpazdnidp0s87fain2im6lk4f4r-mold-2.30.0/bin/ld.mold ${extraBefore+"${extraBefore[@]}"} ${params+"${params[@]}"} ${extraAfter+"${extraAfter[@]}"}
clang: error: linker command failed with exit code 134 (use -v to see invocation)
```

### Expected behavior

`mold` should successfully link without issue.

### Notify maintainers

@azahi @paveloom

---
GitHub: https://github.com/NixOS/nixpkgs/issues/301387
