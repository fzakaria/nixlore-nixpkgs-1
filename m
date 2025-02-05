From: "junjihashimoto" <junjihashimoto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustPlatform.importCargoLock: allow duplicated packages with git.
Date: Wed, 05 Feb 2025 02:39:45 +0000
Message-ID: <282798.c2635574772@nixpkgs.nixlore.dev>
In-Reply-To: <282798@nixpkgs.nixlore.dev>
References: <282798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282798#issuecomment-2635574772
X-GitHub-Login: junjihashimoto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@TomaSajt
I'd like to consider this using a concrete example. It is used in the following places, but which one is problematic?
Assuming all of them are problems, I'll try adding a "registry" directory to each one and compare the results.
```
$ git grep cargoDepsCopy
pkgs/applications/blockchains/zcash/default.nix:    # cargoDepsCopy gets unset after postPatch.
pkgs/applications/blockchains/zcash/default.nix:    configureFlagsArray+=("RUST_VENDORED_SOURCES=$cargoDepsCopy")
pkgs/applications/misc/pagefind/default.nix:      cd $cargoDepsCopy/lindera-unidic
pkgs/build-support/rust/hooks/cargo-setup-hook.sh:        export cargoDepsCopy="$(realpath "$(stripHash $cargoDeps)")"
pkgs/build-support/rust/hooks/cargo-setup-hook.sh:        cargoDepsCopy="$(realpath "$(pwd)/$sourceRoot/${cargoRoot:+$cargoRoot/}${cargoVendorDir}")"
pkgs/build-support/rust/hooks/cargo-setup-hook.sh:    config="$cargoDepsCopy/.cargo/config.toml"
pkgs/build-support/rust/hooks/cargo-setup-hook.sh:      --subst-var-by vendor "$cargoDepsCopy"
pkgs/build-support/rust/hooks/cargo-setup-hook.sh:    cargoDepsLockfile="$cargoDepsCopy/Cargo.lock"
pkgs/build-support/rust/hooks/cargo-setup-hook.sh:      echo "Cargo.lock is not the same in $cargoDepsCopy"
pkgs/build-support/rust/hooks/cargo-setup-hook.sh:    unset cargoDepsCopy
pkgs/by-name/ca/cargo-tauri/test-app.nix:    substituteInPlace $cargoDepsCopy/libappindicator-sys-*/src/lib.rs \
pkgs/by-name/ce/celeste/package.nix:    pushd $cargoDepsCopy/librclone-sys
pkgs/by-name/cl/clash-verge-rev/unwrapped.nix:    substituteInPlace $cargoDepsCopy/libappindicator-sys-*/src/lib.rs \
pkgs/by-name/cl/clash-verge-rev/unwrapped.nix:    substituteInPlace $cargoDepsCopy/sysproxy-*/src/linux.rs \
pkgs/by-name/di/difftastic/package.nix:    patch -d $cargoDepsCopy/libmimalloc-sys-0.1.24/c_src/mimalloc \
pkgs/by-name/fi/firecracker/package.nix:    substituteInPlace $cargoDepsCopy/aws-lc-sys-*/aws-lc/crypto/asn1/a_bitstr.c \
pkgs/by-name/gi/gitbutler/package.nix:    tomlq -ti 'del(.lints) | del(.workspace.lints)' "$cargoDepsCopy"/gix*/Cargo.toml
pkgs/by-name/mi/mistral-rs/package.nix:    rm "$cargoDepsCopy"/llguidance-*/build.rs
pkgs/by-name/os/oscavmgr/package.nix:    alvr_session=$(echo $cargoDepsCopy/alvr_session-*/)
pkgs/by-name/ov/overlayed/package.nix:    substituteInPlace $cargoDepsCopy/libappindicator-sys-*/src/lib.rs \
pkgs/by-name/po/pot/package.nix:    substituteInPlace $cargoDepsCopy/libappindicator-sys-*/src/lib.rs \
pkgs/by-name/rq/rquickshare/package.nix:    substituteInPlace $cargoDepsCopy/libappindicator-sys-*/src/lib.rs \
pkgs/by-name/ru/rustdesk-flutter/package.nix:    if [ $cargoDepsCopy ]; then # That will be inherited to buildDartPackage and it doesn't have cargoDepsCopy
pkgs/by-name/ru/rustdesk-flutter/package.nix:      substituteInPlace $cargoDepsCopy/libappindicator-sys-*/src/lib.rs \
pkgs/by-name/sl/slimevr/package.nix:      pushd $cargoDepsCopy/libappindicator-sys
pkgs/by-name/st/stardust-xr-server/package.nix:    install -D ${cpm-cmake}/share/cpm/CPM.cmake $(echo $cargoDepsCopy/stereokit-sys-*/StereoKit)/build/cpm/CPM_0.32.2.cmake
pkgs/by-name/te/termusic/package.nix:    pushd $cargoDepsCopy/stream-download
pkgs/by-name/te/termusic/package.nix:    substituteInPlace $cargoDepsCopy/stream-download/src/lib.rs \
pkgs/by-name/tr/treedome/package.nix:    substituteInPlace $cargoDepsCopy/libappindicator-sys-*/src/lib.rs \
pkgs/by-name/ve/veloren/package.nix:    cat <<'EOF' | tee "$cargoDepsCopy"/vek-*/build.rs
pkgs/development/tools/devpod/default.nix:        substituteInPlace $cargoDepsCopy/libappindicator-sys-*/src/lib.rs \
pkgs/servers/clickhouse/default.nix:    corrosionDepsCopy="$cargoDepsCopy"
pkgs/servers/clickhouse/default.nix:    rustDepsCopy="$cargoDepsCopy"
pkgs/servers/clickhouse/default.nix:      cargoDepsCopy="$corrosionDepsCopy" cargoSetupPostPatchHook
pkgs/servers/clickhouse/default.nix:      cargoDepsCopy="$rustDepsCopy" cargoSetupPostPatchHook
```
