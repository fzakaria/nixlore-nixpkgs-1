From: "foxos21" <foxos21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: Orca-Slicer 2.2.0 MeshBoolean.cpp
Date: Tue, 29 Oct 2024 10:55:13 +0000
Message-ID: <352078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352078
X-GitHub-Login: foxos21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

idk who to ask
@r-ryantm

### Steps To Reproduce

Steps to reproduce the behavior:
1. build

### Build log
```
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file src/libslic3r/MeshBoolean.cpp.rej
error: builder for '/nix/store/bdkjgw39wynf4gfmw3b0sap771k5avwv-orca-slicer-2.2.0.drv' failed with exit code 1;
       last 10 log lines:
       > Running phase: patchPhase
       > applying patch /nix/store/7jq52w8wjqykpiycbvhy1qkfw9rfr339-0001-not-for-upstream-CMakeLists-Link-against-webkit2gtk-.patch
       > patching file src/CMakeLists.txt
       > Hunk #1 succeeded at 188 with fuzz 1 (offset 13 lines).
       > applying patch /nix/store/v6c7kmf13nfrjgqyyr2j8m4xz9jf9wnf-meshboolean-const.patch
       > patching file src/libslic3r/MeshBoolean.cpp
       > Reversed (or previously applied) patch detected!  Assume -R? [n]
       > Apply anyway? [n]
       > Skipping patch.
       > 1 out of 1 hunk ignored -- saving rejects to file src/libslic3r/MeshBoolean.cpp.rej
       For full logs, run 'nix-store -l /nix/store/bdkjgw39wynf4gfmw3b0sap771k5avwv-orca-slicer-2.2.0.drv'.
```
### Additional context
```
# TO BUILD 
#  nix-build -E 'with import <nixpkgs> { }; callPackage ./orca-slicer.nix { } '

{ lib, fetchFromGitHub, fetchpatch, bambu-studio, opencv2 }:

bambu-studio.overrideAttrs (
  finalAttrs: previousAttrs: {
    version = "2.2.0";
    pname = "orca-slicer";

    src = fetchFromGitHub {
      owner = "SoftFever";
      repo = "OrcaSlicer";
      rev = "v${finalAttrs.version}";
      sha256 = "sha256-h+cHWhrp894KEbb3ic2N4fNTn13WlOSYoMsaof0RvRI=";
    };

    buildInputs = previousAttrs.buildInputs ++ [ opencv2 ];

    # Download and apply the patch
    patches = [
      (fetchpatch {
        url = "https://raw.githubusercontent.com/prusa3d/PrusaSlicer/refs/heads/master/src/libslic3r/MeshBoolean.cpp";
        sha256 = "sha256-Ya3+OlvDsFgN+51Xzf+GsZUKWQms7BGhdsnfyYYlp3Q=";
      })
    ];

    preFixup = ''
      gappsWrapperArgs+=(
        --set WEBKIT_DISABLE_COMPOSITING_MODE 1
      )
    '';

    postInstall = ''
      mv $out/LICENSE.txt $out/share/OrcaSlicer/LICENSE.txt
    '';

    meta = with lib; {
      description = "G-code generator for 3D printers (Bambu, Prusa, Voron, VzBot, RatRig, Creality, etc.)";
      homepage = "https://github.com/SoftFever/OrcaSlicer";
      license = licenses.agpl3Only;
      maintainers = with maintainers; [ zhaofengli ovlach pinpox ];
      mainProgram = "orca-slicer";
      platforms = platforms.linux;
    };
  }
)
```
### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.56, NixOS, 24.05 (Uakari), 24.05.5993.cd3e8833d706`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/352078
