From: "magneticflux-" <magneticflux-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: electron-unwrapped-28.2.10
Date: Mon, 08 Apr 2024 00:03:12 +0000
Message-ID: <302457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302457
X-GitHub-Login: magneticflux-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build `electron-unwrapped-28.2.10`

### Build log
```
Running phase: unpackPhase
unpackPhase completed in 35 seconds
Running phase: patchPhase
applying patch /nix/store/qn9vd010ylciqv44d6wahrmkshysqphl-cross-compile.patch
patching file build/toolchain/linux/unbundle/BUILD.gn
applying patch /nix/store/fjrcvjbm60cyssfsh24y1fjhb3m4af9g-no-build-timestamps.patch
patching file build/compute_build_timestamp.py
Hunk #1 succeeded at 101 (offset 7 lines).
applying patch /nix/store/6vy0aq93la5bw5rbqp6ckjxy5mjk6zzy-widevine-79.patch
patching file third_party/widevine/cdm/BUILD.gn
Hunk #1 succeeded at 22 with fuzz 2 (offset 8 lines).
applying patch /nix/store/kysac7gkm7480yqa85v494kh4vycc97q-angle-wayland-include-protocol.patch
patching file third_party/angle/BUILD.gn
Hunk #1 succeeded at 588 (offset 99 lines).
Hunk #2 succeeded at 1183 (offset 104 lines).
patching file third_party/angle/src/third_party/volk/BUILD.gn
applying patch /nix/store/p57bs1svsz91d2vm41knifi2j327zlxs-chromium-initial-prefs.patch
patching file chrome/browser/first_run/first_run_internal_linux.cc
applying patch /nix/store/838ngmr2y2bplcvkjvgjn1gdjhyayqmg-chromium-120-llvm-17.patch
patching file build/config/compiler/BUILD.gn
applying patch /nix/store/cdzsrjbhi7h3dfis0jnb52kj1cva7qk2-b9bef8e9555645fc91fab705bec697214a39dbc1.patch
patching file build/config/linux/atspi2/BUILD.gn
yarn config v1.22.22
success Set "yarn-offline-mirror" to "/nix/store/xi7gvn71f2zk3h1lw2ljcn5h9s9cqmwq-offline".
Done in 0.04s.
yarn install v1.22.22
[1/4] Resolving packages...
[2/4] Fetching packages...
[3/4] Linking dependencies...
warning " > @electron/lint-roller@1.10.0" has incorrect peer dependency "typescript@^4.5.5".
[4/4] Building fresh packages...
warning Ignored scripts due to flag.
Done in 8.10s.
applying in src: build_gn.patch
applying in src: dcheck.patch
applying in src: accelerator.patch
applying in src: blink_file_path.patch
applying in src: blink_local_frame.patch

// ...

applying in src: prevent_mojotrap_event_re-ordering.patch
applying in src: m122_cherry_pick_cve-2024-25062_libxml_fix.patch
applying in src: allowlist_devtools_for_file_access_permission.patch
applying in src: update_crashpad_to_37afd37401253ebcebcf6e07ce15c8cfecb1a1cc.patch
applying in src: m122_webcodecs_disable_async_videoframe_readback_to_mitigate_a.patch
error: src/content/test/data/gpu/webcodecs/copyTo.html: No such file or directory
/nix/store/ym5fm2km11rn0fb6z6n6zd16fwi5p159-stdenv-linux/setup: line 131: pop_var_context: head of shell_variables not a function context

```
### Additional context

I suspect this is due to the update to `28.2.10` here https://github.com/NixOS/nixpkgs/pull/301327. This update added a new Chromium patch `m122_webcodecs_disable_async_videoframe_readback_to_mitigate_a.patch`, which references `content/test/data/gpu/webcodecs/copyTo.html` (in the Chromium src tree). However, the `content/test/data` tree is removed in `postFetch` (here https://github.com/NixOS/nixpkgs/blob/993b2faf93b9376b21c41223d76878dbad925c5f/pkgs/development/tools/electron/info.json#L16) so the application of the patches in `postPatch` (here https://github.com/NixOS/nixpkgs/blob/e207b4cff36123aeea4e6c2c99459212e5d2e3cc/pkgs/development/tools/electron/common.nix#L119-L133) fails.

### Notify maintainers

@teutat3s @yu-re-ka

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.25, NixOS, 24.05 (Uakari), 24.05.20240407.bfa4741`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.21.1`
 - nixpkgs: `/nix/store/77141lx8086n0nmcd42xval8r8na9n0z-4a8s8p76gw7acnshd1jf6a4j9qdw5mb9-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/302457
