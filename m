From: "Thiago-Assis-T" <Thiago-Assis-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: statusnotifier-systray-gtk4
Date: Sun, 11 Aug 2024 22:36:17 +0000
Message-ID: <334000.c2282911308@nixpkgs.nixlore.dev>
In-Reply-To: <334000@nixpkgs.nixlore.dev>
References: <334000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334000#issuecomment-2282911308
X-GitHub-Login: Thiago-Assis-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not a dev yet, but tried to do something here is what i tried:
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

      packages.${system}.default = pkgs.stdenv.mkDerivation {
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

      };

    };
}

```
this is what came out when I ran nix build: 
```
build flags: -j16
[1/12] Compiling C object src/libstatusnotifier-systray-gtk4.so.0.1.0.p/snwatcher.c.o
[2/12] Compiling C object examples/demo.p/demo.c.o
[3/12] Compiling C object src/libstatusnotifier-systray-gtk4.so.0.1.0.p/snitem.c.o
FAILED: src/libstatusnotifier-systray-gtk4.so.0.1.0.p/snitem.c.o 
gcc -Isrc/libstatusnotifier-systray-gtk4.so.0.1.0.p -Isrc -I../src -I/nix/store/wysb3rkzzyldq1r79v846zydz50lhk45-glib-2.80.4-dev/include -I/nix/store/wysb3rkzzyldq1r79v846zydz50lhk45-glib-2.80.4-dev/include/glib-2.0 -I/nix/store/ff27cfibl>
../src/snitem.c:28:32: error: 'PATH_MAX' undeclared here (not in a function)
   28 |         char          iconpath[PATH_MAX];
      |                                ^~~~~~~~
../src/snitem.c:29:32: error: 'NAME_MAX' undeclared here (not in a function)
   29 |         char          iconname[NAME_MAX + 1];
      |                                ^~~~~~~~
../src/snitem.c: In function 'find_cached_icon_path':
../src/snitem.c:156:1: warning: control reaches end of non-void function [-Wreturn-type]
  156 | }
      | ^
../src/snitem.c: In function 'find_cached_icon_name':
../src/snitem.c:165:1: warning: control reaches end of non-void function [-Wreturn-type]
  165 | }
      | ^
At top level:
cc1: note: unrecognized command-line option '-Wno-incompatible-function-pointer-types' may have been intended to silence earlier diagnostics
```

where should I go from here? can anyone link me some usefull resource?
