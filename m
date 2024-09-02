From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Odinlang project fails to build, reason: ld cannot find <static libraries> no such file or directory.
Date: Mon, 02 Sep 2024 09:32:12 +0000
Message-ID: <338972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338972
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When I try to build my Odinlang project using nix-build -A package, I get the following errors:

> /nix/store/qsx2xqqm0lp6d8hi86r4y0rz5v9m62wn-binutils-2.42/bin/ld: cannot find -l:/nix/store/5kqscq1vk49zpjw5h3gqmnlzb87wfvli-odin-0-unstable-2024-08-05/share/vendor/raylib/linux/libraygui.a: No such file or directory

> /nix/store/qsx2xqqm0lp6d8hi86r4y0rz5v9m62wn-binutils-2.42/bin/ld: cannot find -l:/nix/store/5kqscq1vk49zpjw5h3gqmnlzb87wfvli-odin-0-unstable-2024-08-05/share/vendor/raylib/linux/libraylib.a: No such file or directory

When I check the respective locations, I can see the static library files are where they are supposed to be. So then why does ld state they are not present?

### Steps To Reproduce
1. Clone nixpkgs.
2. Add my package.
3. nix-build -A search.

Package derivation
```
{
  lib,
  odin,
  xorg,
  libGL,
  stdenv,
  fetchFromGitHub,
}:
 
stdenv.mkDerivation (finalAttrs: {
  version = "V1.0";
  pname = "search";
 
  src = fetchFromGitHub {
    repo = "Search";
    owner = "Vonixxx";
    rev = finalAttrs.version;
    hash = "sha256-VIxdF3+/3CjPw/L/e44oEDvZ8uPUpXcq8RPo4Eidn7M=";
  };
 
  buildInputs = [
    odin
    libGL
    xorg.libX11
  ];
 
  buildPhase = ''
    runHook preBuild
 
    odin build Src -file -out:search
 
    runHook postBuild
  '';
 
  installPhase = ''
    runHook preInstall
 
    install -Dm755 search $out/bin
 
    runHook postInstall
  '';
 
  meta = {
    inherit (odin.meta) platforms;
    description = "A Simple Search Utility";
    homepage = "https://github.com/Vonixxx/Search";
    license = lib.licenses.gpl3;
    maintainers = with lib.maintainers; [ vonixxx ];
    mainProgram = "search";
  };
})
```
### Expected behavior
The package should build. I also have a nix develop flake, which works and lets me compile the project as well as execute it.

Nix develop flake
```
{
 inputs = {
   nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
 };
 
 outputs = {
   nixpkgs
 , ...
 }:
 
 let
  inherit (pkgs)
   mkShell;
 
  inherit (pkgs.lib)
   makeLibraryPath;
 
  pkgs = import nixpkgs {
    system = "x86_64-linux";
  };
 in {
   devShells.x86_64-linux.default = mkShell {
     buildInputs = with pkgs; [
       libGL
       odin
       xorg.libX11
     ];
 
     LD_LIBRARY_PATH = with pkgs; "$LD_LIBRARY_PATH:${
        makeLibraryPath [
         libGL
         xorg.libX11
        ]
     }";
   };
 };
}
```
### Additional context
I have tried the following:

- Use lld instead of ld.
- Use autoPatchelfHook as suggested on the [forum post](https://discourse.nixos.org/t/raylib-static-library-files-not-found-by-ld/50159) I made.
- Manually point to the static library files by using NIX_CFLAGS_COMPILE, i.e. -l${odin}/share/vendor/raylib/linux/libraylib.a and -l${odin}/share/vendor/raylib/linux/libraygui.a.
- Copied the static library files in my home directory, and manually pointed to them as above.
- Enabled RAYLIB_SHARED as an option for Odinlang, which makes use of the dynamic library instead of the static ones.
- Tried makeBinaryWrapper just as [ols](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/ol/ols/package.nix#L50) uses.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.0-valve19, NixOS, 24.11 (Vicuna), 24.11.20240828.71e91c4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/887hpp8a2i99n9jjwcvz6qkhhhqsvzkg-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/338972
