From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildBazelPackage doesn't work with example Bazel project
Date: Sun, 16 Mar 2025 20:22:24 +0000
Message-ID: <390484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390484
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
# bug.nix
let
  pkgs =
    import
      (builtins.fetchTarball "https://github.com/NixOS/nixpkgs/archive/573c650e8a14b2faa0041645ab18aed7e60f0c9a.tar.gz")
      { };
in
pkgs.buildBazelPackage {
  src = pkgs.fetchFromGitHub {
    owner = "bazelbuild";
    repo = "examples";
    rev = "b09df520b12c5ac05dd282f2f4b0235ec4ca40f3";
    hash = "sha256-RsvOVX10lNupPZ79in0aNnxhf7FUfVlM2xM5nJm5a3c=";
  };
  sourceRoot = "source/rust-examples/01-hello-world";
  # Can't use bazel_7 because of https://github.com/NixOS/nixpkgs/issues/390395.
  bazel = pkgs.bazel_6;
  bazelTargets = [ "//:bin" ];
  buildAttrs = { };
  fetchAttrs = {
    nativeBuildInputs = [ pkgs.libtool ];
    hash = "sha256-ZsDQK/y4nC1AgMUSs7YRDusUUJ7F9FRPsHuLE7i4QRg=";
  };
  pname = "01-hello-world";
  version = "0";
}
```
```
❯ nix-build bug.nix
this derivation will be built:
  /nix/store/i49fhyxz2nmhsz8k00vhkvk2zs1h793v-01-hello-world-0.drv
building '/nix/store/i49fhyxz2nmhsz8k00vhkvk2zs1h793v-01-hello-world-0.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/4sak2kckvi2n4sc3rldgny9fpkllz6n5-source
source root is source/rust-examples/01-hello-world
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Extracting Bazel installation...
Loading: 
ERROR: Error computing the main repository mapping: in module dependency chain <root> -> rules_rust@0.57.1: Error accessing registry https://bcr.bazel.build/: Unknown host: bcr.bazel.build

error: builder for '/nix/store/i49fhyxz2nmhsz8k00vhkvk2zs1h793v-01-hello-world-0.drv' failed with exit code 48;
       last 12 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/4sak2kckvi2n4sc3rldgny9fpkllz6n5-source
       > source root is source/rust-examples/01-hello-world
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > Extracting Bazel installation...
       > Loading:
       > ERROR: Error computing the main repository mapping: in module dependency chain <root> -> rules_rust@0.57.1: Error accessing registry https://bcr.bazel.build/: Unknown host: bcr.bazel.build
       > 
       For full logs, run 'nix-store -l /nix/store/i49fhyxz2nmhsz8k00vhkvk2zs1h793v-01-hello-world-0.drv'.
```
cc maintainers @mboes @uri-canva @cbley @olebedev @groodt @aherrmann @ylecornec

---
GitHub: https://github.com/NixOS/nixpkgs/issues/390484
