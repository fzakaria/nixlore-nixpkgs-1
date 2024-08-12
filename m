From: "Thiago-Assis-T" <Thiago-Assis-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: statusnotifier-systray-gtk4
Date: Mon, 12 Aug 2024 02:48:29 +0000
Message-ID: <334000.c2283029332@nixpkgs.nixlore.dev>
In-Reply-To: <334000@nixpkgs.nixlore.dev>
References: <334000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334000#issuecomment-2283029332
X-GitHub-Login: Thiago-Assis-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, here is the progress I made:
```nix
{
  description = "A very basic flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
    slstatusnotifier-systray-gtk4-src = {
      url = "git+https://codeberg.org/janetski/statusnotifier-systray-gtk4";
      flake = false;
    };
  };

  outputs = { self, nixpkgs, slstatusnotifier-systray-gtk4-src }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs { inherit system; };

    in {

      packages.${system}.default = pkgs.clangStdenv.mkDerivation {
        name = "statusnotifier-systray-gtk4";
        src = slstatusnotifier-systray-gtk4-src;
        outputs = [ "out" ];
        nativeBuildInputs = with pkgs; [
          meson
          ninja
          pkg-config
          vala
          gi-docgen
          gobject-introspection
          gdk-pixbuf
          gtk4
        ];
        enableParallelBuilding = true;
        preBuild = ''
          export PREFIX=$out/usr/local
        '';
        buildPhase = ''
          meson compile 
          meson install 
        '';

      };

    };
}
```
and the error I'm stoped at:
```
@nix { "action": "setPhase", "phase": "buildPhase" }
Running phase: buildPhase
INFO: autodetecting backend as ninja
INFO: calculating backend command to run: /nix/store/4mwzwdhdiqviz9bsb4i8ngy5j04qkvf5-ninja-1.12.1/bin/ninja
^M[0/12] Compiling C object src/libstatusnotifier-systray-gtk4.so.0.1.0.p/sndbusmenu.c.o^M[0/12] Compiling C object src/libstatusnotifier-systray-gtk4.so.0.1.0.p/snitem.c.o^M[0/12] Compiling C object src/libstatusnotifier-systray-gtk4.so.>
FAILED: src/libstatusnotifier-systray-gtk4.so.0.1.0.p/snitem.c.o 
clang -Isrc/libstatusnotifier-systray-gtk4.so.0.1.0.p -Isrc -I../src -I/nix/store/wysb3rkzzyldq1r79v846zydz50lhk45-glib-2.80.4-dev/include -I/nix/store/wysb3rkzzyldq1r79v846zydz50lhk45-glib-2.80.4-dev/include/glib-2.0 -I/nix/store/ff27cfi>
../src/snitem.c:28:25: error: use of undeclared identifier 'PATH_MAX'
   28 |         char          iconpath[PATH_MAX];
      |                                ^
../src/snitem.c:29:25: error: use of undeclared identifier 'NAME_MAX'
   29 |         char          iconname[NAME_MAX + 1];
      |                                ^
../src/snitem.c:84:25: error: use of undeclared identifier 'PATH_MAX'
   84 |         char          iconpath[PATH_MAX];
      |                                ^
../src/snitem.c:85:25: error: use of undeclared identifier 'NAME_MAX'
   85 |         char          iconname[NAME_MAX + 1];
      |                                ^
../src/snitem.c:340:25: error: use of undeclared identifier 'NAME_MAX'
  340 |                 if (len == 0 || len > NAME_MAX) {
      |                                       ^
../src/snitem.c:378:17: error: use of undeclared identifier 'PATH_MAX'
  378 |                 if (len + 1 > PATH_MAX) {
      |                               ^
../src/snitem.c:682:29: error: use of undeclared identifier 'PATH_MAX'
  682 |         if (len != 0 && len + 1 <= PATH_MAX && access(nameorpath, R_OK) == 0) {
      |                                    ^
../src/snitem.c:685:32: error: use of undeclared identifier 'NAME_MAX'
  685 |         } else if (len != 0 && len <= NAME_MAX) {
      |                                       ^
8 errors generated.
^M[4/12] Compiling C object src/libstatusnotifier-systray-gtk4.so.0.1.0.p/snsystray.c.o^M[5/12] Compiling C object src/libstatusnotifier-systray-gtk4.so.0.1.0.p/sndbusmenu.c.o
ninja: build stopped: subcommand failed.

```
