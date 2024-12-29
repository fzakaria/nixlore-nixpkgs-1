From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unstable fixed derviation in bazel projects (w/ bzlmod)
Date: Sun, 29 Dec 2024 11:53:08 +0000
Message-ID: <369091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369091
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NixOS/bazel 

I am maintaining a few projects that whose fixed derivation hashes
sometimes change and have to be adapted; here a few recent PRs to fix these:

For [bant](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ba/bant/package.nix), PR's that were fixing the hash 
https://github.com/NixOS/nixpkgs/pull/364432
https://github.com/NixOS/nixpkgs/pull/356601
https://github.com/NixOS/nixpkgs/pull/350381
https://github.com/NixOS/nixpkgs/pull/341609

for [Perf data converter](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/pe/perf_data_converter/package.nix) PRs
https://github.com/NixOS/nixpkgs/pull/367215
https://github.com/NixOS/nixpkgs/pull/356599

The problem seems to arise due to bazel baking in some system-specfic paths
into the derivation; typically I see references to openjdk inclues, such as the
following error:

```
ERROR: /build/output/external/googletest~1.14.0.bcr.1/BUILD.bazel:80:11: Compiling googlemock/src/gmock.cc failed: The include path '/nix/store/f042x32jfm94d3cgaga8d6xl8vy6sg46-openjdk-21.0.5+11/include' references a path outside of the execution root.
```

.. or

```
> ERROR: /build/output/external/abseil-cpp~20240116.1/absl/flags/BUILD.bazel:116:11: Compiling absl/flags/internal/commandlineflag.cc failed: The include path '/nix/store/f042x32jfm94d3cgaga8d6xl8vy6sg46-openjdk-21.0.5+11/include' references a path outside of the execution root.
> ERROR: /build/output/external/abseil-cpp~20240116.1/absl/base/BUILD.bazel:60:11: Compiling absl/base/log_severity.cc [for tool] failed: The include path '/nix/store/f042x32jfm94d3cgaga8d6xl8vy6sg46-openjdk-21.0.5+11/include' references a path outside of the execution root.
> ERROR: /build/source/src/quipper/BUILD:243:11: Compiling src/quipper/address_mapper.cc failed: The include path '/nix/store/f042x32jfm94d3cgaga8d6xl8vy6sg46-openjdk-21.0.5+11/include' references a path outside of the execution root.
> ERROR: /build/source/src/quipper/BUILD:98:11: Compiling src/quipper/base/logging.cc failed: The include path '/nix/store/f042x32jfm94d3cgaga8d6xl8vy6sg46-openjdk-21.0.5+11/include' references a path outside of the execution root.
```

The packages in question use bzlmod exclucisvely (so they also use a [central registry as input](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ba/bant/package.nix#L13). So maybe it is only happening with derviations coming out of bzlmod ?

I suspect whenever the JDK changes, a fixed derivation picking up the new environment changes; maybe paths that refer to `/nix/store/..`. paths have to be patched out of that fixed derivation ?

I noticed https://github.com/NixOS/nixpkgs/pull/362195 - is this maybe solving a releated issue @boltzmannrain ?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/369091
