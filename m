From: "Andrew Field" <27866671+andrew-field@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iw4x-launcher: 1.1.6 -> 1.1.9-a.4
Date: Tue, 08 Dec 2026 12:45:17 +0000
Message-ID: <599227.patch.35ec122296ab@nixpkgs.nixlore.dev>
In-Reply-To: <599227@nixpkgs.nixlore.dev>
References: <599227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599227/commits/35ec122296abd0e9e6ad525c37a3dd99805be7d0
X-GitHub-Login: andrew-field
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/iw/iw4x-launcher/dependencies.nix | 193 ++++++++++++++++++
 pkgs/by-name/iw/iw4x-launcher/package.nix     |  89 ++++++--
 2 files changed, 267 insertions(+), 15 deletions(-)
 create mode 100644 pkgs/by-name/iw/iw4x-launcher/dependencies.nix

diff --git a/pkgs/by-name/iw/iw4x-launcher/dependencies.nix b/pkgs/by-name/iw/iw4x-launcher/dependencies.nix
new file mode 100644
index 000000000000..542db91d5ea5
--- /dev/null
+++ b/pkgs/by-name/iw/iw4x-launcher/dependencies.nix
@@ -0,0 +1,193 @@
+{
+  lib,
+  fetchurl,
+}:
+let
+  # Nix operates in a sandbox so we need to fetch each required build2 package archive.
+  bpkgArchives = [
+    {
+      name = "libboost-asio-1.91.0.tar.gz";
+      path = fetchurl {
+        url = "https://pkg.cppget.org/1/stable/boost/libboost-asio-1.91.0.tar.gz";
+        hash = "sha256-PZUoQDjM4ewXqcYZ1FAlvqYqtnfdFanQYXMzOaBCdSw=";
+      };
+    }
+    {
+      name = "libboost-beast-1.91.0.tar.gz";
+      path = fetchurl {
+        url = "https://pkg.cppget.org/1/stable/boost/libboost-beast-1.91.0.tar.gz";
+        hash = "sha256-nZ9wL0PA5bIlNrSIosnnZtgMG4tvXF2ATO0u565sR+U=";
+      };
+    }
+    {
+      name = "libboost-json-1.91.0.tar.gz";
+      path = fetchurl {
+        url = "https://pkg.cppget.org/1/stable/boost/libboost-json-1.91.0.tar.gz";
+        hash = "sha256-Ulm6Gky6OUkn1NWGfBpTjEjKtXBbfjeB/hxO5awLf8w=";
+      };
+    }
+    {
+      name = "libboost-process-1.91.0.tar.gz";
+      path = fetchurl {
+        url = "https://pkg.cppget.org/1/stable/boost/libboost-process-1.91.0.tar.gz";
+        hash = "sha256-3GsW8DlN8HsWi4Lytl59D7LC6+Csu14kMleuqzKJeMo=";
+      };
+    }
+    {
+      name = "libboost-system-1.91.0.tar.gz";
+      path = fetchurl {
+        url = "https://pkg.cppget.org/1/stable/boost/libboost-system-1.91.0.tar.gz";
+        hash = "sha256-+AmfC4fmg0pvjBt1oz0XMSGF4eS1J+obuXok46+iEtg=";
+      };
+    }
+    {
+      name = "libssl-3.3.1.tar.gz";
+      path = fetchurl {
+        url = "https://pkg.cppget.org/1/stable/openssl/libssl-3.3.1.tar.gz";
+        hash = "sha256-NXctUk8cnHFUfC3k2rxaoDkMuCKS6fkAXLzWlzflmYU=";
+      };
+    }
+    {
+      name = "libcrypto-3.3.1.tar.gz";
+      path = fetchurl {
+        url = "https://pkg.cppget.org/1/stable/openssl/libcrypto-3.3.1.tar.gz";
+        hash = "sha256-VTE+PLw/IoBy8CCwWRF7plTCcWx7ltUqMWoQ+PNAx7Q=";
+      };
+    }
+    {
+      name = "libftxui-4.1.1.tar.gz";
+      path = fetchurl {
+        url = "https://pkg.cppget.org/1/stable/FTXUI/libftxui-4.1.1.tar.gz";
+        hash = "sha256-lgC5mHU+2kVK/5E7b6rYeTvb6I2t6mFMYVay8s3vOpM=";
+      };
+    }
+    {
+      name = "libblake3-1.8.7.tar.gz";
+      path = fetchurl {
+        url = "https://pkg.cppget.org/1/testing/BLAKE3/libblake3-1.8.7.tar.gz";
+        hash = "sha256-EH4nYz1ioeSVGcl+QPmaLq1iR82MVb1OiTb8avL2Kwc=";
+      };
+    }
+    {
+      name = "libminiz-3.0.2+2.tar.gz";
+      path = fetchurl {
+        url = "https://pkg.cppget.org/1/stable/miniz/libminiz-3.0.2+2.tar.gz";
+        hash = "sha256-wlbX0T0010XnJKAflB0pW9PoEs2N3nAJ4vygNIG2L2k=";
+      };
+    }
+    {
+      name = "libodb-2.6.0.tar.gz";
+      path = fetchurl {
+        url = "https://pkg.cppget.org/1/stable/odb/libodb-2.6.0.tar.gz";
+        hash = "sha256-2+v3LVCzvCO22vt7JEIlLZ939Lq1Tic91JIgeASOfBo=";
+      };
+    }
+    {
+      name = "libodb-sqlite-2.6.0.tar.gz";
+      path = fetchurl {
+        url = "https://pkg.cppget.org/1/stable/odb/libodb-sqlite-2.6.0.tar.gz";
+        hash = "sha256-0VPZ8KTXhqktH/gLQ3OHqmhvSpnqo+eZoYfnK600CF4=";
+      };
+    }
+    {
+      name = "libquill-10.1.0.tar.gz";
+      path = fetchurl {
+        url = "https://pkg.cppget.org/1/testing/quill/libquill-10.1.0.tar.gz";
+        hash = "sha256-8DsAs4cbdb/qpQFctiq6aruOTbpWnTWHYPaiZ8YJaF8=";
+      };
+    }
+    # Fetch the indirect dependencies.
+  ]
+  ++
+    lib.mapAttrsToList
+      (name: hash: {
+        name = "${name}-1.91.0.tar.gz";
+        dependency = true;
+        path = fetchurl {
+          url = "https://pkg.cppget.org/1/stable/boost/${name}-1.91.0.tar.gz";
+          inherit hash;
+        };
+      })
+      {
+        libboost-algorithm = "sha256-NX5kPyeLU/VZTTqVF5MnXeWaUPNv4ef09WJynvcVMOI=";
+        libboost-align = "sha256-Le+xtRaNytAvZgJVCiO8j0jBxTyK7z+75sAerXV12UM=";
+        libboost-array = "sha256-WtAmYX+CchDi6vufsUd+xay1/qq1AhLiEON6E+9eQHM=";
+        libboost-assert = "sha256-5NqdDlkVha2SjJHwThSj8zfn5No1wPlSHGIEcGIpXcY=";
+        libboost-atomic = "sha256-F1+aDHlMNsjDj5grT40CDbAce9bhYyPcFR+RAb/FEZw=";
+        libboost-bind = "sha256-Pi+7fWwlp1UsmKp78Zhwoox6fPOeH3ss+6/FPXZtUQw=";
+        libboost-compat = "sha256-6fzQZdmZgcaeHaPZWG6tmkOmYh6ZcYybdAi0JE8Lm9A=";
+        libboost-concept-check = "sha256-/LGMjMAnmo0NGV4ErLz1fZVnmt+0dcaBcJI71jeK07c=";
+        libboost-config = "sha256-xhpyj2OClo7D1A0G7M2JUozsAEsf6pWvan6bOdek2aE=";
+        libboost-container = "sha256-HixiLbXg/bdRchvqXQKb8W3GyHzBEjxl1jIuIv6lhZk=";
+        libboost-container-hash = "sha256-x8s3Ch244x4vEq7kpmvaDiZUd5/6p2iNiRlGmZszDNU=";
+        libboost-context = "sha256-YOEXM0vLR+CEjxX2xmAYfRhvAA60znhwJie7X2fOmr8=";
+        libboost-conversion = "sha256-iJxHCwZtXMrnj7ki7ErnSd3fbGIHdVPbjMP1wXbITq4=";
+        libboost-core = "sha256-Y4Jvf2N2kHwRAT9ibHpu7sCHvZEyxMQQCjUktb/l7f8=";
+        libboost-date-time = "sha256-Yp4Zd2PHkmi8eJpz49gvhAIUlbrDFIF8vcwTDDfPis0=";
+        libboost-describe = "sha256-57bQdJhc8RqAWHYStHYa6ZXD9iBOVr4pJdjWRZOsdpQ=";
+        libboost-detail = "sha256-0iKYqtYaLt5+qmSGSHOaNvmO407spwIScszEHsdy4NU=";
+        libboost-endian = "sha256-/9K4twfnBR+HlgK5KAam8CD0OL90LGzNIdn8NSR7W48=";
+        libboost-exception = "sha256-vEQk5fV+xjX7GIAHXZI0ugqOTPJxmaiBZ4Q1jBn5tMw=";
+        libboost-filesystem = "sha256-AEkOp44eD44xN4Sy6YV2+FFEZP9jdhpn7+ZZ4W+N2/c=";
+        libboost-function = "sha256-7bRnzxSjzt48sZVkazgmcJyvXWg8WQ6XcnQs+Bcg03Q=";
+        libboost-function-types = "sha256-RJuhuFsuNszAuphWOYNb8NbdNVbZ7hd/xVAK3JoS1r4=";
+        libboost-functional = "sha256-1KFBlgW12+28PGIbPQKEOrx/U0/OKyPTTuUAlsD86Ec=";
+        libboost-fusion = "sha256-TxCyekXkwyRVsjnxDiQOf+6hMwzzgQXjsd0Hfbxsnpk=";
+        libboost-integer = "sha256-SgXufItRfkYbbzi1jEuuv1p4eayV+fhRi15w7dSMcMQ=";
+        libboost-intrusive = "sha256-VxHWQemVdC0EDCO3FQ1t1xS0MNiWWExe20tX5HmCi8Y=";
+        libboost-io = "sha256-AtLf0Jd472dCCz6Sr1X87yFjuEt8DkX5i5B6gtq8o5Y=";
+        libboost-iterator = "sha256-/zJOLn/7jSRZiI3Un2EFaUTP7anFUJEzemSFookZEws=";
+        libboost-lexical-cast = "sha256-yYwtyb7bTOgMejFArpzV8wrR7Njyet6Qs8wDx0GpR6c=";
+        libboost-logic = "sha256-oLhM5ZYiFY0/eqJPFqmFnkep7WoSg8Jun5zfun7mYKQ=";
+        libboost-move = "sha256-yeu531RbRoyQKFxc08F67lUT8Wsn3sHH8pnzSyDTQV8=";
+        libboost-mp11 = "sha256-03iN0dHSR+2y++VGaF6H+lLeBvIIuFKcqwM9D2+Emdg=";
+        libboost-mpl = "sha256-fnEsDMWMtJwoUgJtfoNRzMnF3UT1FiLInRcuaV1t3ng=";
+        libboost-numeric-conversion = "sha256-RK2Xx8BL+I6MTQwU+2ZHCl42SYwo/94IWm1v4d+L2jc=";
+        libboost-optional = "sha256-I2xCXxnTb9KhSU2edLU28WSAMpkVr2WHz79NdYMb12o=";
+        libboost-pool = "sha256-1pko2Y4vpyQ/Ped0UtMa6YA0y3TKralbyxo9T3hb4oA=";
+        libboost-predef = "sha256-nmOA1WO/FKaDRN3RxAvuPvQeJmTmP2WbZelvs6IKxaI=";
+        libboost-preprocessor = "sha256-qItT8p/N5HGcGbLHe4pyDK/nOw5cwGcUGTDR2HlSH2M=";
+        libboost-range = "sha256-xqvIq59Id2RuKE39H0osttyFdNKu1xeLIpcuZ55t74g=";
+        libboost-regex = "sha256-J8QIWzF0LV9R9zYTU0M8w4RBsF+KfLZQT54CXByoFlw=";
+        libboost-scope = "sha256-L0P8cmkoQ0qggz0+nCmDc25bo+jmi5yhmOaFcibaWmM=";
+        libboost-smart-ptr = "sha256-n61u6bF9dFUuvZsQtswnmc5j0E+J7zXx4S5emFvexNg=";
+        libboost-static-string = "sha256-FrvzATONcO7QlMaWjxc0GsbiQqqLAA1XEH5uMhwjmFQ=";
+        libboost-throw-exception = "sha256-rka9mWAwiLbZii8skQeMVix7OcoHgPxULzMO/cC6kZQ=";
+        libboost-tokenizer = "sha256-SFaV7HVj9UFOQh+k21nQlj0YA6zqaVR/kfWRxOUpkEs=";
+        libboost-tuple = "sha256-/DHnj/qPhLA3jJMUMN1Sj81D15Z7j/HBq9ebqEXWu1Q=";
+        libboost-type-index = "sha256-f27gJTEKmKQZG6wPxhfSXgPvv7pxedr0CTyW0MbHIeA=";
+        libboost-type-traits = "sha256-nLlGeouBwMpoGVLZaLoGUfcLoQsm1whJvi3T/0NLsEA=";
+        libboost-typeof = "sha256-mDPyTOUjEFrcttabRh88laMZXE1Kthjt//WfAfi1y4k=";
+        libboost-unordered = "sha256-wWfwMTVOgYka+kEq6+mKMSwxEtW1mbVWCNnYHYvdiXM=";
+        libboost-utility = "sha256-DPZ4FXSNWd1tdI7dZ3S1XfMLNMM6Kn1ahTw6tV2+Jhk=";
+        libboost-variant2 = "sha256-j/G/wK1iQdn291Vm6rF66EvFodCYtTavhBIUr7BTU9Y=";
+        libboost-winapi = "sha256-K1XAk9fWC9ZjyZf6x0r472rm6NVO6N3TtcBBs6HEY34=";
+      }
+  ++ [
+    {
+      name = "libz-1.3.100.tar.gz";
+      dependency = true;
+      path = fetchurl {
+        url = "https://pkg.cppget.org/1/stable/zlib/libz-1.3.100.tar.gz";
+        hash = "sha256-JfOCGXHFXwfG75jcQeW3SHM3tXy53+5tlj5Va/6n4PM=";
+      };
+    }
+    {
+      name = "libzstd-1.5.5+1.tar.gz";
+      dependency = true;
+      path = fetchurl {
+        url = "https://pkg.cppget.org/1/stable/zstd/libzstd-1.5.5+1.tar.gz";
+        hash = "sha256-13iGQsXwTXQuMEgA4tlvXwnftimvHoxyNJbi6BQ7A58=";
+      };
+    }
+    {
+      name = "libsqlite3-3.53.3.tar.gz";
+      dependency = true;
+      path = fetchurl {
+        url = "https://pkg.cppget.org/1/stable/sqlite/libsqlite3-3.53.3.tar.gz";
+        hash = "sha256-0Au5tJtbd1dChGHekt6tuwqKhY0XNRB3QdK00hqdxQ8=";
+      };
+    }
+  ];
+in
+bpkgArchives
diff --git a/pkgs/by-name/iw/iw4x-launcher/package.nix b/pkgs/by-name/iw/iw4x-launcher/package.nix
index 871722c1ffc5..545eb5b0815b 100644
--- a/pkgs/by-name/iw/iw4x-launcher/package.nix
+++ b/pkgs/by-name/iw/iw4x-launcher/package.nix
@@ -1,32 +1,90 @@
 {
   lib,
   fetchFromGitHub,
-  rustPlatform,
-  openssl,
-  pkg-config,
-  zstd,
+  stdenv,
+  build2,
+  bpkg,
+  fetchurl,
 }:
 
-rustPlatform.buildRustPackage (finalAttrs: {
+let
+  bpkgArchives = import ./dependencies.nix { inherit lib fetchurl; };
+in
+stdenv.mkDerivation (finalAttrs: {
   pname = "iw4x-launcher";
-  version = "1.1.6";
+  version = "1.1.8";
 
   src = fetchFromGitHub {
     owner = "iw4x";
     repo = "launcher";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-k1/7E4XKmynHkDWl1LibmaZ2CwXzR4YR3sgCyT+C/ug=";
+    hash = "sha256-b8NCUZ/In5RuIKFLElEoW30118EA/0D8JUoiLtNaJuM=";
   };
 
-  cargoHash = "sha256-2czLiNj/GeD8M0hAlAVeoWh4m7vDG9GoLqber9hvwfE=";
+  strictDeps = true;
 
-  buildInputs = [
-    openssl
-    zstd
+  # At the moment there is a hard requirement for the executable to be in the game directory, which breaks with the nix store.
+  # Until this has changed upstream, patch out that requirement.
+  postPatch = ''
+    substituteInPlace launcher/launcher/launcher.cxx \
+      --replace-fail 'path d (self_path ().parent_path ());' \
+                     'path d (current_path ());'
+  '';
+
+  nativeBuildInputs = [
+    build2
+    bpkg
   ];
-  nativeBuildInputs = [ pkg-config ];
 
-  env.OPENSSL_NO_VENDOR = true;
+  configurePhase = ''
+    runHook preConfigure
+
+    bpkg create -d build-dir cc config.cxx="$CXX" config.install.root="$out"
+
+    runHook postConfigure
+  '';
+
+  buildPhase =
+    let
+      archivePath = archive: "bpkg-packages/${archive.name}";
+      stageArchive =
+        archive: "ln -s ${lib.escapeShellArg archive.path} ${lib.escapeShellArg (archivePath archive)}";
+      # The '?' prefix tells bpkg to build a package only if it is needed.
+      packageArgument =
+        archive: (lib.optionalString (archive.dependency or false) "?") + archivePath archive;
+    in
+    ''
+      runHook preBuild
+
+      # bpkg expects the original archive names, not the hash-prefixed Nix paths.
+      mkdir -p bpkg-packages
+      ${lib.concatMapStringsSep "\n" stageArchive bpkgArchives}
+
+      # Give the dependencies as inputs.
+      bpkg build --yes -d build-dir \
+        ${lib.escapeShellArgs (map packageArgument bpkgArchives)} \
+        launcher/
+
+      runHook postBuild
+    '';
+
+  doCheck = true;
+
+  checkPhase = ''
+    runHook preCheck
+
+    bpkg test -d build-dir launcher
+
+    runHook postCheck
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    bpkg install -d build-dir launcher config.install.root="$out"
+
+    runHook postInstall
+  '';
 
   meta = {
     description = "Official launcher for the IW4x mod";
@@ -34,9 +92,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://iw4x.io";
     downloadPage = "https://github.com/iw4x/launcher";
     changelog = "https://github.com/iw4x/launcher/releases/tag/v${finalAttrs.version}";
-    license = lib.licenses.gpl3Only;
+    license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ andrewfield ];
     mainProgram = "iw4x-launcher";
-    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    platforms = lib.platforms.linux;
+    broken = stdenv.hostPlatform.isDarwin;
   };
 })
