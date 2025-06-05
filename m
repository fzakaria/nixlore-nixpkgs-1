From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] owi: init at 0.2-unstable-2025-05-05
Date: Thu, 05 Jun 2025 04:14:53 +0000
Message-ID: <414133.patch.c8d48f733f56@nixpkgs.nixlore.dev>
In-Reply-To: <414133@nixpkgs.nixlore.dev>
References: <414133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414133/commits/c8d48f733f562151d0e56eadad8e7a6f2dec17f8
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NLNet project: https://nlnet.nl/project/OWI/

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ow/owi/package.nix | 92 +++++++++++++++++++++++++++++++++
 1 file changed, 92 insertions(+)
 create mode 100644 pkgs/by-name/ow/owi/package.nix

diff --git a/pkgs/by-name/ow/owi/package.nix b/pkgs/by-name/ow/owi/package.nix
new file mode 100644
index 000000000000..65d1729540ef
--- /dev/null
+++ b/pkgs/by-name/ow/owi/package.nix
@@ -0,0 +1,92 @@
+{
+  lib,
+  ocaml-ng,
+  fetchFromGitHub,
+  llvmPackages,
+  rustc,
+  zig,
+  makeWrapper,
+  unstableGitUpdater,
+}:
+
+let
+  ocamlPackages = ocaml-ng.ocamlPackages_5_1;
+in
+ocamlPackages.buildDunePackage rec {
+  pname = "owi";
+  version = "0.2-unstable-2025-05-05";
+
+  src = fetchFromGitHub {
+    owner = "ocamlpro";
+    repo = "owi";
+    rev = "e4c2e85f1364714a77a925ec29321cf9b8fe90f4";
+    fetchSubmodules = true;
+    hash = "sha256-ewaAkSyxtiiE8WcHusOyZDesqI61kCEN3pMb99R7Dkw=";
+  };
+
+  nativeBuildInputs = with ocamlPackages; [
+    findlib
+    menhir
+    # unwrapped because wrapped tries to enforce a target and the build
+    # script wants to do its own thing
+    llvmPackages.clang-unwrapped
+    # lld + llc isn't included in unwrapped, so we pull it in here
+    llvmPackages.bintools-unwrapped
+    rustc
+    zig
+    makeWrapper
+  ];
+
+  buildInputs = with ocamlPackages; [
+    bos
+    cmdliner
+    digestif
+    dolmen_type
+    dune-build-info
+    dune-site
+    hc
+    integers
+    menhir
+    menhirLib
+    ocaml_intrinsics
+    patricia-tree
+    prelude
+    processor
+    pyml
+    re2
+    scfg
+    sedlex
+    smtml
+    uutf
+    xmlm
+    yojson
+    z3
+    zarith
+  ];
+
+  postInstall = ''
+    wrapProgram $out/bin/owi \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          llvmPackages.bintools-unwrapped
+          llvmPackages.clang-unwrapped
+          rustc
+          zig
+        ]
+      }
+  '';
+
+  doCheck = false;
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    description = "Symbolic execution for Wasm, C, C++, Rust and Zig";
+    homepage = "https://ocamlpro.github.io/owi/";
+    downloadPage = "https://github.com/OCamlPro/owi";
+    license = lib.licenses.agpl3Plus;
+    maintainers = [ lib.maintainers.ethancedwards8 ];
+    teams = with lib.teams; [ ngi ];
+    mainProgram = "owi";
+  };
+}
