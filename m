From: "genga898" <genga898@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noriskclient-launcher: init at 0.5.16
Date: Mon, 30 Dec 2024 08:48:40 +0000
Message-ID: <350966.c2565185180@nixpkgs.nixlore.dev>
In-Reply-To: <350966@nixpkgs.nixlore.dev>
References: <350966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350966#issuecomment-2565185180
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joygnu Got around the issues, seems like upstream added bun as part of the build dependencies, here is the code with the latest updates, let me know if it works or not.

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
  glfw3-minecraft,
  jdk,
  libGL,
  libX11,
  libXcursor,
  libXext,
  libXrandr,
  libXxf86vm,
}:

rustPlatform.buildRustPackage rec {
  pname = "noriskclient-launcher";
  version = "0.5.20";

  src = fetchFromGitHub {
    owner = "NoRiskClient";
    repo = "noriskclient-launcher";
    tag = "v${version}";
    hash = "sha256-hHOC1nnY080c50SSsf8//n97/LgCC5rq2PnSeOp7+00=";
  };

  npmDeps = fetchNpmDeps {
    name = "${pname}-${version}-npm-deps";
    inherit src;
    forceGitDeps = true;
    hash = "sha256-isMsin/BcEigTw0PVz7LJ4Q1Lp2XBR3MZfLgYevBtHk=";
  };

  forceGitDeps = true;

  makeCacheWritable = true;

  cargoRoot = "src-tauri";

  useFetchCargoVendor = true;
  cargoHash = "sha256-E7WqRhklcwp3ZuTwjFmub79qIjf20F87Wk5sOoU21Cg=";

  buildAndTestSubdir = cargoRoot;

  postPatch = ''

    #Remove the types/bun dev dependency that causes a build error
    substituteInPlace package.json \
      --replace-fail '"vite": "^3.2.3",' '"vite": "^3.2.3"' \
      --replace-fail '"@types/bun": "latest"' ""
  '';

  nativeBuildInputs = [
    npmHooks.npmConfigHook
    nodejs

    cargo-tauri_1.hook

    pkg-config
    wrapGAppsHook3
  ];

  propagatedBuildInputs = [
    openssl
    libsoup_2_4
    webkitgtk_4_0
    glib-networking

    glfw3-minecraft
    jdk

    ## glfw
    libGL
    libX11
    libXcursor
    libXext
    libXrandr
    libXxf86vm
  ];

  meta = {
    description = "Minecraft client application made using svelte + tauri";
    homepage = "https://norisk.gg";
    license = lib.licenses.gpl3Only;
    maintainers = with lib.maintainers; [ genga898 ];
    mainProgram = "no-risk-client";
  };
```
