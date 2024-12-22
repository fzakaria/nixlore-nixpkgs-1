From: "genga898" <genga898@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noriskclient-launcher: init at 0.5.16
Date: Sun, 22 Dec 2024 12:33:18 +0000
Message-ID: <350966.c2558441073@nixpkgs.nixlore.dev>
In-Reply-To: <350966@nixpkgs.nixlore.dev>
References: <350966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350966#issuecomment-2558441073
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @genga898 Maybe the Prismlauncher package could help you with Java and the GLFW error: https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/pr/prismlauncher/package.nix#L124.

I have tried to add the glfw and jdk dependencies, this is the code, could you try building locally and test it out on your end, I don't want to commit any changes yet 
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
  version = "0.5.16";

  src = fetchFromGitHub {
    owner = "NoRiskClient";
    repo = "noriskclient-launcher";
    rev = "refs/tags/v${version}";
    hash = "sha256-nM8yO7UYpSN8iC8DWbpUmrQHTERiqve2AwUt0w/bOTk=";
  };

  npmDeps = fetchNpmDeps {
    name = "${pname}-${version}-npm-deps";
    inherit src;
    forceGitDeps = true;
    hash = "sha256-tk/pZlub+rRDgEB51FA+MmXl6ihoFqBXGc8GaLP8Hu4=";
  };

  forceGitDeps = true;

  makeCacheWritable = true;

  cargoRoot = "src-tauri";

  useFetchCargoVendor = true;
  cargoHash = "sha256-rm0s4GD+aSI9ilfY+8yrR1uuiNC1C9P7BnaEnCCTBQQ=";

  buildAndTestSubdir = cargoRoot;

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
}
```
