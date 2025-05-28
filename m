From: "daniel-heater-imprivata" <daniel-heater-imprivata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libssh2: Missing cmake modules
Date: Wed, 28 May 2025 20:48:59 +0000
Message-ID: <411888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411888
X-GitHub-Login: daniel-heater-imprivata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Attempting to compile and link against `libssh2` from nix yeilds:
```
error: Cannot build '/nix/store/q8358abrsz0ckxxawr3f2rj25mnnkszq-librssconnect-2.2.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/wkmmcd8xny6y4pjdg58r97lci8i5p41m-librssconnect-2.2.0
       Last 25 log lines:
       >   set the policy and suppress this warning.
       >
       > This warning is for project developers.  Use -Wno-dev to suppress it.
       >
       > -- Found Boost: /nix/store/k2cd7msx44va0p87xz5b3pyff4x6kynp-boost-1.87.0-dev/lib/cmake/Boost-1.87.0/BoostConfig.cmake (found version "1.87.0") found components: filesystem program_options
       > -- Found CURL: /nix/store/dw53si81ax5jkn23vpncsiizxzx8bz9b-curl-8.13.0/lib/libcurl.dylib (found version "8.13.0")
       > -- Found LibArchive: /nix/store/6drfczjy4m7k672adzvzibhhj2z33wq4-libarchive-3.7.8-lib/lib/libarchive.dylib (found version "3.7.8")
       > CMake Error at CMakeLists.txt:33 (find_package):
       >   By not providing "FindLibssh2.cmake" in CMAKE_MODULE_PATH this project has
       >   asked CMake to find a package configuration file provided by "Libssh2", but
       >   CMake did not find one.
       >
       >   Could not find a package configuration file provided by "Libssh2" with any
       >   of the following names:
       >
       >     Libssh2Config.cmake
       >     libssh2-config.cmake
       >
       >   Add the installation prefix of "Libssh2" to CMAKE_PREFIX_PATH or set
       >   "Libssh2_DIR" to a directory containing one of the above files.  If
       >   "Libssh2" provides a separate development package or SDK, be sure it has
       >   been installed.
       >
       >
       > -- Configuring incomplete, errors occurred!
       For full logs, run:
         nix log /nix/store/q8358abrsz0ckxxawr3f2rj25mnnkszq-librssconnect-2.2.0.drv
```



### Steps to reproduce

This is my `flake.nix` file:
```
{
  description = "rssconnect C++ library package";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-25.05";
  };

  outputs = { self, nixpkgs }:
    let
      pkgs = nixpkgs.legacyPackages.aarch64-darwin;
    in
    {
      devShells.aarch64-darwin.default = pkgs.mkShell {
        buildInputs = [
          pkgs.cmake
          pkgs.clang
          pkgs.spdlog
          pkgs.boost
          pkgs.openssl
          pkgs.libarchive
          pkgs.curl
          pkgs.asio
          pkgs.libssh2
          pkgs.pkg-config
        ];
      };

      packages.aarch64-darwin = {
      rssconnect = pkgs.stdenv.mkDerivation {
        pname = "librssconnect";
        version = "2.2.0";
        src = builtins.path { path = ./.; name = "source"; };

        nativeBuildInputs = [ pkgs.cmake ];
        buildInputs = [
          pkgs.catch2
          pkgs.spdlog
          pkgs.boost
          pkgs.openssl
          pkgs.libssh2
          pkgs.libarchive
          pkgs.curl
          pkgs.asio
        ];

        cmakeFlags = [ "-DBUILD_SHARED_LIBS=OFF" ];

        installPhase = ''
          mkdir -p $out/lib $out/include
          find . -name "librssconnect.a" -exec cp {} $out/lib/ \;
          cp -r ${./include}/* $out/include/
        '';

        meta = {
          description = "Static library and headers for rssconnect";
          license = pkgs.lib.licenses.mit;
          platforms = pkgs.lib.platforms.unix;
        };
        };
        default = self.packages.aarch64-darwin.rssconnect;
      };
    };
}
```

In `CMakeLists.txt` I have `find_package(Libssh2 REQUIRED)`.

Other nix packages like `boost` and `spdlog` are being found by CMake. I have also used this `CMakeLists.txt` successfully outside of nix.

### Expected behaviour

libssh2 should be found by cmake's `find_pacakge` function

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

unpacking 'https://flakehub.com/f/DeterminateSystems/nixpkgs-weekly/%2A.tar.gz' into the Git cache...
these 4 paths will be fetched (1.12 MiB download, 8.37 MiB unpacked):
  /nix/store/c43rspdvp6ysnb5v2b3ywm867a8x8d6s-DarwinTools-1
  /nix/store/g2r737j05jgy19c2yqnyvs71w8bxk4b1-bash-interactive-5.2p37
  /nix/store/lix6d2f75z87hapz88iam5hx19q6zxhw-nix-info
  /nix/store/hd7cbm7vlab382mc6hr5w87j9y8m473l-readline-8.2p13
copying path '/nix/store/c43rspdvp6ysnb5v2b3ywm867a8x8d6s-DarwinTools-1' from 'https://cache.nixos.org'...
copying path '/nix/store/hd7cbm7vlab382mc6hr5w87j9y8m473l-readline-8.2p13' from 'https://cache.nixos.org'...
copying path '/nix/store/g2r737j05jgy19c2yqnyvs71w8bxk4b1-bash-interactive-5.2p37' from 'https://cache.nixos.org'...
copying path '/nix/store/lix6d2f75z87hapz88iam5hx19q6zxhw-nix-info' from 'https://cache.nixos.org'...
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.5.0, macOS 15.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Determinate Nix 3.6.1) 2.29.0`
 - nixpkgs: `/nix/store/ixvvywbvyf8yx0v3bsdy46v0nyw2dcya-source`

### Notify maintainers

@SuperSandro2000

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/411888
