From: "genga898" <genga898@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Phoenix Code Editor
Date: Wed, 11 Dec 2024 10:27:43 +0000
Message-ID: <364069.c2535457747@nixpkgs.nixlore.dev>
In-Reply-To: <364069@nixpkgs.nixlore.dev>
References: <364069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/364069#issuecomment-2535457747
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`error: failed to run custom build command for phoenix-code-ide v3.10.0 (/build/source/src-tauri)` is the error I am getting, seems like the Cargo.lock file fetches the previous production version rather than the latest.

```nix
{
  lib,
  fetchFromGitHub,
  fetchNpmDeps,
  npmHooks,
  nodejs,

  rustPlatform,
  cargo-tauri_1,

  pkg-config,
  wrapGAppsHook3,

  openssl,
  libsoup_2_4,
  webkitgtk_4_0,
  glib-networking,
  gst_all_1,
}:

rustPlatform.buildRustPackage rec {
  pname = "phoenix-desktop";
  version = "prod-app-v3.10.0";

  src = fetchFromGitHub {
    owner = "phcode-dev";
    repo = "phoenix-desktop";
    rev = "refs/tags/${version}";
    hash = "sha256-12hFXPlIYQQ9oRr/Hn7guVo8YmWTmmsUSsjyFl5H5Vc=";
  };

  npmDeps = fetchNpmDeps {
    name = "${pname}-${version}-npm-deps";
    inherit src;
    forceGitDeps = true;
    hash = "sha256-9vvizv2IRo+pVlYvgJVersp5vQ5Tn/8og/Q87n/MCBY=";
  };

  postPatch = ''
    substituteInPlace package.json \
      --replace-fail '"postinstall": "node ./src-build/downloadNodeBinary.js",' "" \
      --replace-fail '"cleanNodeBinary": "node src-build/cleanNodeBinary.js",' "" \
  '';

  cargoRoot = "src-tauri";

  useFetchCargoVendor = true;
  cargoHash = "sha256-JO6asaZLaqOXiSYxxvEYsRinVxO0O3kBn8AG5WRgaX0=";

  buildAndTestSubdir = cargoRoot;

  nativeBuildInputs = [
    npmHooks.npmConfigHook
    nodejs

    cargo-tauri_1.hook

    pkg-config
    wrapGAppsHook3
  ];

  buildInputs = [
    openssl
    libsoup_2_4
    webkitgtk_4_0
    glib-networking

    # Optional plugins for media playback
    gst_all_1.gst-plugins-base
    gst_all_1.gst-plugins-good
    gst_all_1.gst-plugins-bad
    gst_all_1.gst-plugins-ugly
    gst_all_1.gst-libav
  ];

  meta = {
    description = "";
    homepage = "";
    changelog = "";
    license = lib.licenses.agpl3Only;
    maintainers = with lib.maintainers; [ genga898 ];
  };
}
```
