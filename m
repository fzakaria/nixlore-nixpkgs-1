From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] llvmPackages: llvmPackages_{16,18} -> llvmPackages_19
Date: Tue, 19 Nov 2024 02:26:05 +0000
Message-ID: <354107.c2484573779@nixpkgs.nixlore.dev>
In-Reply-To: <354107@nixpkgs.nixlore.dev>
References: <354107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354107#issuecomment-2484573779
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW these are the packages I built on aarch64 and x64 darwin
```nix
{ pkgs ? import ./. {} }:

let
  channel-blockers = with pkgs; [
    cachix
    cargo
    #darwin.linux-builder
    devenv
    freshBootstrapTools.test
    git
    go
    inkscape
    mariadb
    nix
    nix-info
    nix-info-tested
    nixpkgs-review
    pandoc
    python3
    qt5.qtmultimedia
    #qt6.qtmultimedia
    vim
  ];
  gstreamer-env = let
    inherit (pkgs)
      buildEnv
      glib-networking
      gst_all_1
      wrapGAppsNoGuiHook
    ;
  in
  buildEnv rec {
    name = "gstreamer-env";
    paths = with gst_all_1; [
      gst-devtools
      gst-editing-services
      gst-libav
      gst-plugins-bad
      gst-plugins-base
      gst-plugins-good
      #gst-plugins-rs
      gst-plugins-ugly
      #gst-plugins-viperfx
      gstreamer
      #gstreamermm
      #gst-vaapi
    ];
    nativeBuildInputs = [ wrapGAppsNoGuiHook ];
    buildInputs = paths ++ [ glib-networking ];
    extraOutputsToInstall = [ "out" "bin" "man" ];
    pathsToLink = [ "/bin" "/share/man/man1" ];
    postBuild = ''
      rm -- $out/bin/.*
      gappsWrapperArgsHook
      wrapGAppsHook
    '';
  };
in
  pkgs.mkShell {
  packages = channel-blockers ++ (with pkgs; [
    R
    cargo
    cpio
    cscope
    direnv
    duckdb
    fd
    ffmpeg_7
    freshBootstrapTools.test
    fzf
    gimp
    gstreamer-env
    jq
    jujutsu
    kdiff3
    moreutils
    nix
    nix-output-monitor
    ocaml
    octave
    pandoc
    patchutils
    ripgrep
    rustc
    screen
    sqlite
    swift
    tkdiff
    transmission_4-qt
    transmission_4-gtk
    tree
    uv
    vim-full
    zsh
  ]) ++ (with pkgs.ocaml-ng.ocamlPackages; [
    containers
    dune_3
    findlib
    fmt
    menhir
    merlin
    ounit2
    utop
  ]) ++ (with pkgs.python3Packages; [
    clarabel
    cvxpy
    matplotlib
    numpy
    pandas
    polars
    scs
  ]);
}
```
