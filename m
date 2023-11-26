From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacsPackages.emacspy: init at unstable-2023-03-04
Date: Sun, 26 Nov 2023 08:20:56 +0000
Message-ID: <270061.patch.f9792e4d8b62@nixpkgs.nixlore.dev>
In-Reply-To: <270061@nixpkgs.nixlore.dev>
References: <270061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270061/commits/f9792e4d8b6255f7ec72697ad084a5a98f9ea4f2
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emacs/elisp-packages/manual-packages.nix  |  2 +
 .../manual-packages/emacspy/default.nix       | 66 +++++++++++++++++++
 2 files changed, 68 insertions(+)
 create mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/emacspy/default.nix

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix
index d53ee7056a89..c56b77f124e5 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix
@@ -29,6 +29,8 @@ in
 
   emacspeak = callPackage ./manual-packages/emacspeak { };
 
+  emacspy = callPackage ./manual-packages/emacspy { };
+
   ess-R-object-popup = callPackage ./manual-packages/ess-R-object-popup { };
 
   evil-markdown = callPackage ./manual-packages/evil-markdown { };
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/emacspy/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/emacspy/default.nix
new file mode 100644
index 000000000000..869c102bdfb2
--- /dev/null
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/emacspy/default.nix
@@ -0,0 +1,66 @@
+{ lib, stdenv, emacs, fetchFromGitHub, fetchpatch, pkg-config, python3 }:
+
+stdenv.mkDerivation {
+  pname = "emacspy";
+  version = "unstable-2023-03-04";
+
+  src = fetchFromGitHub {
+    owner = "zielmicha";
+    repo = "emacspy";
+    rev = "2cdb3bf7e25b4b0562b57df045a329b4ee694c3b";
+    hash = "sha256-B4BP9hPywwqVfYCGnAqbM8ZVVgnua1E2tDk7X9aoUfQ=";
+  };
+
+  patches = [
+    # Add floats and __eq__
+    (fetchpatch {
+      url = "https://github.com/zielmicha/emacspy/commit/ecbb069761d63315edf7ce2d871aded1629bffd9.patch";
+      hash = "sha256-5OHj0RXUvofyo7kHjSY5foGfXwnuMCo7hXf5qoRAIHo=";
+    })
+    # Add __len__ and __iter__
+    (fetchpatch {
+      url = "https://github.com/zielmicha/emacspy/commit/80d06901c53ecc84bc3f26bd32bbe6fb54e2e5b0.patch";
+      hash = "sha256-5Ux16ER2dpl//28Gt/KmYCIY1IsPpqjJNKCduI2xt1c=";
+    })
+    # Provide emacspy to Emacs
+    (fetchpatch {
+      url = "https://github.com/zielmicha/emacspy/commit/087049f49d95cba5252acf2bcf893f153123c8b5.patch";
+      hash = "sha256-5Vwmwqm/MELym87Cc7XR+ff8qW97jgM+CUVWTrQ3OfQ=";
+    })
+    # Fix python pkg-config
+    (fetchpatch {
+      url = "https://github.com/zielmicha/emacspy/commit/6b5bf82a53f4e22f0af03d4f2562765dbf766ebb.patch";
+      hash = "sha256-im+g/vhXgskdd0wxOlA8YC5VCAcSmizIyrUtrRDEHeM=";
+    })
+  ];
+
+  preBuild = ''
+    rm emacs-module.h
+  '';
+
+  nativeBuildInputs = [
+    pkg-config
+    python3.pkgs.cython
+  ];
+
+  buildInputs = [
+    emacs
+    python3
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm444 -t $out/share/emacs/site-lisp/ emacspy.so
+
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://github.com/zielmicha/emacspy";
+    description = "Program Emacs in Python instead of ELisp (i.e. write dynamic modules for Emacs in Python)";
+    maintainers = [ lib.maintainers.marsam ];
+    license = lib.licenses.mit;
+    inherit (emacs.meta) platforms;
+  };
+}
