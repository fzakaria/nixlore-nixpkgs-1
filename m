From: "mlaradji" <mlaradji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_taskwarrior_2.6.2_=E2=86=92_3.0.0?=
Date: Sun, 07 Apr 2024 18:45:45 +0000
Message-ID: <300679.c2041559223@nixpkgs.nixlore.dev>
In-Reply-To: <300679@nixpkgs.nixlore.dev>
References: <300679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300679#issuecomment-2041559223
X-GitHub-Login: mlaradji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @stupidcomputer,

First of all, I suggest that, instead of upgrading 2.6 to 3.0, we should have two different packages, taskwarrior2 and taskwarrior3. This is because the database and the sync workflow were completely changed in taskwarrior3, and because of that taskwarrior3 is not backwards-compatible with taskwarrior2. (Note however, that migration from 2 to 3 is straightforward).

Anyway, I managed to build taskwarrior 3.0 on nix through the following configuration:
## taskwarrior.nix
```nix
{
  rustPlatform,
  rustc,
  cargo,
  corrosion,
  lib,
  stdenv,
  fetchFromGitHub,
  cmake,
  libuuid,
  gnutls,
  python3,
  xdg-utils,
  installShellFiles,
}:
stdenv.mkDerivation rec {
    pname = "taskwarrior";
    version = "fd306712b85dda3ea89de4e617aebeb98b2ede80";
    src = fetchFromGitHub {
      owner = "GothenburgBitFactory";
      repo = "taskwarrior";
      rev = "fd306712b85dda3ea89de4e617aebeb98b2ede80";
      fetchSubmodules = true;
      sha256 = "sha256-vzfHq/LHfnTx6CVGFCuO6W5aSqj1jVqldMdmyciSDDk=";
    };

  postPatch = ''
    substituteInPlace src/commands/CmdNews.cpp \
      --replace "xdg-open" "${lib.getBin xdg-utils}/bin/xdg-open"
  '';

  nativeBuildInputs = [
    cmake
    libuuid
    gnutls
    python3
    installShellFiles
    corrosion
    cargo
    rustc
    rustPlatform.cargoSetupHook
  ];

  doCheck = true;
  preCheck = ''
    patchShebangs --build test
  '';
  checkTarget = "test";

  cargoDeps = rustPlatform.fetchCargoTarball {
    name = "${pname}-${version}-cargo-deps";
    inherit src;
    sourceRoot = src.name;
    hash = "sha256-DIu5hF7TFki5Zi2NnEjVRAd1VyQariN/cqh/ibBo74A=";
  };
  cargoRoot = "./";
  preConfigure = ''
    export CMAKE_PREFIX_PATH="${corrosion}:$CMAKE_PREFIX_PATH"
  '';

  postInstall = ''
    # ZSH is installed automatically from some reason, only bash and fish need
    # manual installation
    installShellCompletion --cmd task \
      --bash $out/share/doc/task/scripts/bash/task.sh \
      --fish $out/share/doc/task/scripts/fish/task.fish
    rm -r $out/share/doc/task/scripts/bash
    rm -r $out/share/doc/task/scripts/fish
    # Install vim and neovim plugin
    mkdir -p $out/share/vim-plugins
    mv $out/share/doc/task/scripts/vim $out/share/vim-plugins/task
    mkdir -p $out/share/nvim
    ln -s $out/share/vim-plugins/task $out/share/nvim/site
  '';

  meta = with lib; {
    description = "Highly flexible command-line tool to manage TODO lists";
    homepage = "https://taskwarrior.org";
    license = licenses.mit;
    maintainers = with maintainers; [marcweber oxalica];
    mainProgram = "task";
    platforms = platforms.unix;
  };
}
```

However, to build the sync server (taskchampion-sync-server), a different derivation needs to be used. (I have already a working derivation for taskchampion-sync-server. Let me know if you would like that as well).
