From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verso: init at 0-unstable-2025-06-15
Date: Mon, 07 Jul 2025 04:38:02 +0000
Message-ID: <418476.c3043451346@nixpkgs.nixlore.dev>
In-Reply-To: <418476@nixpkgs.nixlore.dev>
References: <418476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418476#issuecomment-3043451346
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a cleaned up and improved version:
```nix
{
  lib,
  rustPlatform,
  fetchFromGitLab,

  llvmPackages_14,
  m4,
  pkg-config,
  python3,
  wrapGAppsHook3,
  writableTmpDirAsHomeHook,

  fontconfig,
  freetype,
  gst_all_1,
  libGL,
  libunwind,
  libX11,
  libxkbcommon,
  openssl,
  wayland,
  zlib,
}:

rustPlatform.buildRustPackage (finalAttrs: {
  pname = "verso";
  version = "0-unstable-2025-06-15";

  src = fetchFromGitLab {
    owner = "verso-browser";
    repo = "verso";
    rev = "ace264e0e73da37bfb14818d92f0e54946ce9871";
    hash = "sha256-gjg7qs2ik1cJcE6OTGN4KdljqJDGokCo4JdR+KopMJw=";
  };

  depsExtraArgs = {
    # The vendoring process copies subdirectories, but there are some files that
    # try to read files from their parent directories during build time
    # We avoid this issue by placing the used file into the subdirectory
    postBuild = ''
      pushd $out/git/*/components/net
      cp ../../resources/rippy.png ./rippy.png
      substituteInPlace image_cache.rs \
        --replace-fail '../../resources/rippy.png' './rippy.png'
      popd
    '';
  };

  cargoHash = "sha256-dYsqr9c5n2lDt1K9EpAzkJXwmr2eJ+ExT53dlTEYraY=";

  env.RUSTC_BOOTSTRAP = 1;

  postPatch = ''
    # The original script assumes things about the directory layout of the build
    substituteInPlace "$cargoDepsCopy"/script_bindings-*/codegen/run.py \
      --replace-fail "SERVO_ROOT =" "SERVO_ROOT = '$(pwd)' #"

    # Set a better default resource directory search path
    substituteInPlace src/config.rs --replace-fail \
      "let root_dir = std::env::current_dir()" \
      "let root_dir = { use std::str::FromStr; std::path::PathBuf::from_str(\"$out/share/verso\") }"

    # This is not actually needed, since we have versoview next to verso
    # Feel free to remove
    substituteInPlace verso/src/main.rs --replace-fail \
      "let versoview_path = current_exe().unwrap().parent().unwrap().join(\"versoview\");" \
      "let versoview_path = std::path::Path::new(\"$out/bin/versoview\");"
  '';

  # Fix invalid option errors during linking
  # https://github.com/mozilla/nixpkgs-mozilla/commit/c72ff151a3e25f14182569679ed4cd22ef352328
  preConfigure = ''
    unset AS
  '';

  cargoBuildFlags = [
    "-p=versoview"
    "-p=verso"
  ];

  nativeBuildInputs = [
    llvmPackages_14.llvm
    m4
    pkg-config
    python3
    rustPlatform.bindgenHook
    wrapGAppsHook3
    writableTmpDirAsHomeHook
  ];

  buildInputs = [
    fontconfig
    freetype
    gst_all_1.gstreamer
    gst_all_1.gst-plugins-base
    gst_all_1.gst-plugins-good
    gst_all_1.gst-plugins-bad
    gst_all_1.gst-plugins-ugly
    libunwind
    libX11
    openssl
    zlib
  ];

  # Note: it might be better to disable automatic wrapping and only wrap versoview
  preFixup = ''
    gappsWrapperArgs+=(
      --prefix LD_LIBRARY_PATH : ${
        lib.makeLibraryPath [
          libGL
          libxkbcommon
          wayland
        ]
      }
    )
  '';

  postInstall = ''
    # Install resources to our patched default location
    mkdir -p "$out/share/verso"
    cp -r ./resources "$out/share/verso/resources"
  '';

  doCheck = false;
})
```

I am using sway WM and it is very broken in non-floating mode.

Also, I have not checked whether the gst_all_1 stuff is needed.
(`wrapGAppsHook3` was added so that the `gst_all_1` stuff actually applies somehow)
