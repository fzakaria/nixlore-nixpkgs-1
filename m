From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doctr: init at 0.7.0.
Date: Sun, 05 Nov 2023 21:35:30 +0000
Message-ID: <265735.patch.a21d9b3da0b6@nixpkgs.nixlore.dev>
In-Reply-To: <265735@nixpkgs.nixlore.dev>
References: <265735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265735/commits/a21d9b3da0b6ef00ff83ed6245241ece50fe9b1f
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also includes required dependencies.
---
 .../python-modules/doctr/default.nix          | 140 +++++++++++++++++
 .../python-modules/doctr/doctr-ocr-example.py |  57 +++++++
 .../doctr/nixos-website-screenshot.pdf        | Bin 0 -> 16984 bytes
 .../doctr/nixos-website-screenshot.png        | Bin 0 -> 19440 bytes
 .../python-modules/mplcursors/default.nix     |  41 +++++
 .../python-modules/pypdfium2/bin.nix          | 147 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   6 +
 7 files changed, 391 insertions(+)
 create mode 100644 pkgs/development/python-modules/doctr/default.nix
 create mode 100644 pkgs/development/python-modules/doctr/doctr-ocr-example.py
 create mode 100644 pkgs/development/python-modules/doctr/nixos-website-screenshot.pdf
 create mode 100644 pkgs/development/python-modules/doctr/nixos-website-screenshot.png
 create mode 100644 pkgs/development/python-modules/mplcursors/default.nix
 create mode 100644 pkgs/development/python-modules/pypdfium2/bin.nix

diff --git a/pkgs/development/python-modules/doctr/default.nix b/pkgs/development/python-modules/doctr/default.nix
new file mode 100644
index 000000000000..028d5611c467
--- /dev/null
+++ b/pkgs/development/python-modules/doctr/default.nix
@@ -0,0 +1,140 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, fetchpatch
+
+, fetchurl
+, python3
+, runCommand
+, runCommandLocal
+
+, importlib-metadata
+, numpy
+, scipy
+, h5py
+, opencv4
+, pypdfium2-bin
+, pyclipper
+, shapely
+, langdetect
+, rapidfuzz
+, matplotlib
+, weasyprint
+, pillow
+, defusedxml
+, mplcursors
+, unidecode
+, tqdm
+, huggingface-hub
+, torch
+, torchvision
+, onnx
+}:
+
+let
+  # Note [doctr-cache-offline]:
+  # Pre-download some doctr models here to use in offline-only NixOS tests.
+  # You can find the model URLs in doctr/models/{detection,recognition}/MODEL_TYPE/pytorch.py
+  doctr-offline-models-dir = runCommandLocal "doctr-cache" {} ''
+    mkdir -p $out/models
+
+    ln -s ${fetchurl {
+      # `db_resnet50_rotation` from: https://github.com/mindee/doctr/blob/v0.7.0/doctr/models/detection/differentiable_binarization/pytorch.py#L44-L49
+      url = "https://github.com/mindee/doctr/releases/download/v0.4.1/db_resnet50-1138863a.pt";
+      sha256 = "09pp7f51cimgfvh4a5ykfsvyrxid861vr42sfllra7g63wx8cf0i";
+    }} "$out/models/db_resnet50-1138863a.pt&src=0"  # the '&src=0' is intended, doctr looks for the file named this way
+
+    ln -s ${fetchurl {
+      # `crnn_vgg16_bn` from: https://github.com/mindee/doctr/blob/v0.7.0/doctr/models/recognition/crnn/pytorch.py#L23-L29
+      url = "https://github.com/mindee/doctr/releases/download/v0.3.1/crnn_vgg16_bn-9762b0b0.pt";
+      sha256 = "1qknw4y1jlvni972kg2sjxki8sb90x7p18ba1f21abfgvjqb0qlp";
+    }} "$out/models/crnn_vgg16_bn-9762b0b0.pt&src=0"  # the '&src=0' is intended, doctr looks for the file named this way
+  '';
+
+in
+
+buildPythonPackage rec {
+  pname = "python-doctr";
+  version = "0.7.0";
+
+  src = fetchFromGitHub {
+    owner = "mindee";
+    repo = "doctr";
+    rev = "v${version}";
+    hash = "sha256-mBkSr2t9w4VATpeinLvIq7lpGnkqhR99HG3EjNTPSrk=";
+  };
+
+  patches = [
+    # TODO: Remove when https://github.com/mindee/doctr/pull/1373 is merged and available, or when nixpkgs has newer versions
+    (fetchpatch {
+      url = "https://github.com/mindee/doctr/commit/e00cc79696a0b8d163f5429e94d8bbe944cf02ef.patch";
+      name = "doctr-Relax-Pillow-version-bounds.patch";
+      hash = "sha256-oUBvp3Eqj+h2G1D7VQLPbXpdUTr3xM4n30rKaj+YomA=";
+    })
+  ];
+
+  postPatch = ''
+    substituteInPlace pyproject.toml --replace "opencv-python" "opencv"
+  '';
+
+  propagatedBuildInputs = [
+    # Main dependencies from:
+    #     https://github.com/mindee/doctr/blob/v0.7.0/pyproject.toml#L34-L55
+    importlib-metadata
+    numpy
+    scipy
+    h5py
+    opencv4
+    pypdfium2-bin
+    pyclipper
+    shapely
+    langdetect
+    rapidfuzz
+    matplotlib
+    weasyprint
+    pillow
+    defusedxml
+    mplcursors
+    unidecode
+    tqdm
+    huggingface-hub
+
+    # Torch dependencies from:
+    #     https://github.com/mindee/doctr/blob/v0.7.0/pyproject.toml#L62-L66
+    torch
+    torchvision
+    onnx
+  ];
+
+  # Tests produce
+  #     TypeError: calling <function parseq at 0x7ffecb71f5b0> returned PARSeq(...), not a test
+  # Not clear yet what's needed to make them work.
+  doCheck = false;
+
+  passthru.tests =
+    let
+      simpleWordDetectionTest = inputFile: expectedDetectedWord:
+        runCommand
+          "doctr-ocr-test-output"
+          {
+            nativeBuildInputs = [
+              (python3.withPackages (ps: with ps; [ doctr ]))
+            ];
+          }
+          ''
+            python ${./doctr-ocr-example.py} --offline-models-dir ${doctr-offline-models-dir} --input-file "${inputFile}" > $out
+            grep --quiet -F -i '${expectedDetectedWord}' "$out" || (echo >&2 "doctr failed to detect the word '${expectedDetectedWord}' in input file '${inputFile}'; detection output is in $out" && exit 1)
+          '';
+    in {
+      image-ocr = simpleWordDetectionTest ./nixos-website-screenshot.png "declarative";
+      pdf-ocr = simpleWordDetectionTest ./nixos-website-screenshot.pdf "declarative";
+    };
+
+  meta = with lib; {
+    description = "Seamless, high-performing & accessible library for OCR-related tasks powered by Deep Learning";
+    homepage = "https://mindee.github.io/doctr/";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ chpatrick nh2 ];
+    platforms = [ "x86_64-linux" ]; # because `pypdfium2` is only packed for this so far
+  };
+}
diff --git a/pkgs/development/python-modules/doctr/doctr-ocr-example.py b/pkgs/development/python-modules/doctr/doctr-ocr-example.py
new file mode 100644
index 000000000000..1f625d9067fe
--- /dev/null
+++ b/pkgs/development/python-modules/doctr/doctr-ocr-example.py
@@ -0,0 +1,57 @@
+# Based on example from https://github.com/mindee/doctr/tree/v0.7.0#reading-files
+import argparse
+import importlib
+
+from pathlib import Path
+
+from doctr.io import DocumentFile
+from doctr.models import ocr_predictor
+
+
+# Monkey-patch doctr so that it loads model files from a local dir
+# instead of downloading them from the Internet.
+def patch_doctr_download(real_cache_dir) -> None:
+    def safe_download_from_url(
+        url: str,
+        file_name = None,
+        hash_prefix = None, # ignored
+        cache_dir = None, # ignored
+        cache_subdir = None,
+    ):
+        if not isinstance(file_name, str):
+            file_name = url.rpartition('/')[-1]
+
+        folder_path = real_cache_dir if cache_subdir is None else real_cache_dir / cache_subdir
+        file_path = folder_path.joinpath(file_name)
+
+        if not file_path.is_file():
+            raise RuntimeError(f"Tried to load model from {file_path} but it doesn't exist.")
+
+        print(f"Loading model from {file_path}")
+        return file_path
+
+    importlib.import_module("doctr.models.utils.pytorch").download_from_url = safe_download_from_url
+
+
+def main():
+    parser = argparse.ArgumentParser()
+    parser.add_argument("--offline-models-dir", dest="offline_models_dir", type=Path, required=True)
+    parser.add_argument("--input-file", dest="input_file", type=Path, required=True)
+    args = parser.parse_args()
+
+    patch_doctr_download(args.offline_models_dir)
+
+    model = ocr_predictor(
+        pretrained=True,
+        det_arch="db_resnet50_rotation",
+        reco_arch="crnn_vgg16_bn",
+    )
+    if args.input_file.name.lower().endswith(".pdf"):
+        doc = DocumentFile.from_pdf(args.input_file)
+    else:
+        doc = DocumentFile.from_images(args.input_file)
+    result = model(doc)
+    print(result.export())  # print as JSON
+
+if __name__ == "__main__":
+    main()
diff --git a/pkgs/development/python-modules/doctr/nixos-website-screenshot.pdf b/pkgs/development/python-modules/doctr/nixos-website-screenshot.pdf
new file mode 100644
index 0000000000000000000000000000000000000000..65837fe27898359754600d28852cde57af89ac01
GIT binary patch
literal 16984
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
A6aWAK

literal 0
HcmV?d00001

diff --git a/pkgs/development/python-modules/doctr/nixos-website-screenshot.png b/pkgs/development/python-modules/doctr/nixos-website-screenshot.png
new file mode 100644
index 0000000000000000000000000000000000000000..33e989c86a1acec3dea1d857865356f62b73be49
GIT binary patch
literal 19440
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
AdjJ3c

literal 0
HcmV?d00001

diff --git a/pkgs/development/python-modules/mplcursors/default.nix b/pkgs/development/python-modules/mplcursors/default.nix
new file mode 100644
index 000000000000..7ca06b4d7fa4
--- /dev/null
+++ b/pkgs/development/python-modules/mplcursors/default.nix
@@ -0,0 +1,41 @@
+{ lib
+, fetchpatch
+, buildPythonPackage
+, fetchFromGitHub
+
+, matplotlib
+, setuptools-scm
+, pytest
+}:
+
+buildPythonPackage rec {
+  pname = "mplcursors";
+  version = "0.5.2";
+
+  src = fetchFromGitHub {
+    owner = "anntzer";
+    repo = "mplcursors";
+    rev = "v${version}";
+    hash = "sha256-qtFhSl7ZThAsXXOs1I9dk/ymlwNjr6rHmN6lItX9CdE=";
+  };
+
+  # This package uses setuptools-scm to derive the version from the git repo (which we don't have),
+  # so use this environment variable to set it manually instead.
+  SETUPTOOLS_SCM_PRETEND_VERSION = version;
+
+  nativeBuildInputs = [
+    pytest
+  ];
+
+  propagatedBuildInputs = [
+    matplotlib
+    setuptools-scm
+  ];
+
+  meta = with lib; {
+    description = "Interactive data selection cursors for Matplotlib";
+    homepage = "https://mplcursors.readthedocs.io";
+    license = licenses.zlib;
+    maintainers = with maintainers; [ chpatrick nh2 ];
+  };
+}
diff --git a/pkgs/development/python-modules/pypdfium2/bin.nix b/pkgs/development/python-modules/pypdfium2/bin.nix
new file mode 100644
index 000000000000..70eb4a9943c7
--- /dev/null
+++ b/pkgs/development/python-modules/pypdfium2/bin.nix
@@ -0,0 +1,147 @@
+{ lib
+, stdenv
+, runCommand
+, buildPythonPackage
+, fetchFromGitHub
+, fetchurl
+, callPackage
+
+, build
+, numpy
+, pillow
+, pytest
+, setuptools-scm
+}:
+let
+  # TODO: Ideally we would build pdfium from source (libreoffice also uses it),
+  # but it's quite complicated as it's a Chromium project.
+
+  # Full version as published on https://github.com/bblanchon/pdfium-binaries/releases
+  pdfiumVersion = "121.9.6110.0";
+
+  supportedPdfiumBinVersions = { # keyed by nixpkgs platform name, also used in `meta.platforms` below
+    x86_64-linux = {
+      platformFileInfix = "linux-x64";
+      hash = "sha256-d1tFlzJuh0q7gzwbVegPngxkiCdL/5kXZTOs/aXATlE=";
+    };
+  };
+
+  pdfium =
+    if !builtins.hasAttr stdenv.hostPlatform.system supportedPdfiumBinVersions
+      then throw "Unsupported platform for pypdfium2 (please add it if it's available)."
+      else supportedPdfiumBinVersions.${stdenv.hostPlatform.system};
+
+  parsedNumericVersionComponents = # Turns e.g. `"121.9.6110.0"` into `[121 9 6110 0]`.
+    let jsonList = map builtins.fromJSON (lib.splitVersion pdfiumVersion);
+    in
+      assert lib.length jsonList == 4;
+      assert lib.all lib.isInt jsonList;
+      jsonList;
+  pdfiumVersion_major = lib.elemAt parsedNumericVersionComponents 0;
+  pdfiumVersion_minor = lib.elemAt parsedNumericVersionComponents 1;
+  pdfiumVersion_build = lib.elemAt parsedNumericVersionComponents 2;
+  pdfiumVersion_patch = lib.elemAt parsedNumericVersionComponents 3;
+
+  # Contains more than a single dir; `builtins.fetchTarball` and `fetchzip` cannot handle that yet,
+  # so we need to manually unpack it below.
+  pdfiumPrebuiltTar = (fetchurl {
+    url = "https://github.com/bblanchon/pdfium-binaries/releases/download/chromium/${toString pdfiumVersion_build}/pdfium-${pdfium.platformFileInfix}.tgz";
+    hash = pdfium.hash;
+  });
+
+  pdfium-bin = runCommand "pdfium-bin" {} ''
+    mkdir "$out"
+    tar xf "${pdfiumPrebuiltTar}" --directory "$out"
+  '';
+
+  ctypesgen_pypdfium_fork_package =
+    { lib
+    , buildPythonApplication
+    , fetchFromGitHub
+    , toml
+    , setuptools-scm
+    }:
+      buildPythonApplication rec {
+        pname = "ctypesgen";
+        version = "3a811c28160b7c742f97ee50bfe55b18d4021ca0";
+
+        src = fetchFromGitHub {
+          owner = "pypdfium2-team"; # fork needed for `pypdfium2`
+          repo = "ctypesgen";
+          rev = version;
+          hash = "sha256-VqZ7Xn/7mrBjzIA7RUQt4WkrOttJMb4XmFWPpGtPfHY=";
+        };
+
+        # This package uses setuptools-scm to derive the version from the git repo (which we don't have),
+        # so use this environment variable to set it manually instead.
+        SETUPTOOLS_SCM_PRETEND_VERSION = "1.1.1+g${version}"; # we use the most recent tag and append the git version
+
+        doCheck = false;
+
+        propagatedBuildInputs = [
+          toml
+          setuptools-scm
+        ];
+      };
+  ctypesgen_pypdfium_fork = callPackage ctypesgen_pypdfium_fork_package {};
+
+in buildPythonPackage rec {
+  pname = "pypdfium2";
+  version = "4.24.0";
+
+  src = fetchFromGitHub {
+    owner = "pypdfium2-team";
+    repo = "pypdfium2";
+    rev = version;
+    hash = "sha256-dH7IViCfcYuCLZAuqHkl03aXOeFEjm93zKiRraxGeGQ=";
+  };
+
+  # Following instructions from section
+  # > With caller-built data files (this is expected to work offline)
+  # https://github.com/pypdfium2-team/pypdfium2/tree/30c60af438b7cd90e22d42dd2ba5bffdeb568c42#install-source-caller
+  # with the addition of `--compile-libdirs`, which fixes `ctypesgen` warning:
+  #     WARNING: Could not load library 'pdfium'. Okay, I'll try to load it at runtime instead.
+  preConfigure = ''
+    "${ctypesgen_pypdfium_fork}/bin/ctypesgen" \
+      --library pdfium \
+      --compile-libdirs "${pdfium-bin}/lib" \
+      --runtime-libdirs "${pdfium-bin}/lib" \
+      --headers "${pdfium-bin}"/include/fpdf*.h \
+      -o src/pypdfium2_raw/bindings.py \
+      --strip-build-path=. \
+      --no-srcinfo
+
+    cat > src/pypdfium2_raw/version.json <<END
+    {
+      "major": ${toString pdfiumVersion_major},
+      "minor": ${toString pdfiumVersion_minor},
+      "build": ${toString pdfiumVersion_build},
+      "patch": ${toString pdfiumVersion_patch},
+      "n_commits": 0,
+      "hash": null,
+      "origin": "pdfium-binaries/nixos",
+      "flags": []
+    }
+    END
+
+    export PDFIUM_PLATFORM='prepared!system:${toString pdfiumVersion_build}'
+
+    # The `setup.py` invocation uses the `export`ed variables above.
+  '';
+
+  propagatedBuildInputs = [
+    build
+    setuptools-scm
+    numpy
+    pytest
+    pillow
+  ];
+
+  meta = with lib; {
+    description = "Python bindings to PDFium";
+    homepage = "https://pypdfium2.readthedocs.io/";
+    license = with licenses; [ asl20 /* or */ bsd3 ];
+    maintainers = with maintainers; [ chpatrick nh2 ];
+    platforms = builtins.attrNames supportedPdfiumBinVersions;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0562fbf3b0e7..54c0786ec0d4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3244,6 +3244,8 @@ self: super: with self; {
 
   doctest-ignore-unicode = callPackage ../development/python-modules/doctest-ignore-unicode { };
 
+  doctr = callPackage ../development/python-modules/doctr { };
+
   docutils = callPackage ../development/python-modules/docutils { };
 
   docx2python = callPackage ../development/python-modules/docx2python { };
@@ -7048,6 +7050,8 @@ self: super: with self; {
 
   mpi4py = callPackage ../development/python-modules/mpi4py { };
 
+  mplcursors = callPackage ../development/python-modules/mplcursors { };
+
   mpldatacursor = callPackage ../development/python-modules/mpldatacursor { };
 
   mplfinance = callPackage ../development/python-modules/mplfinance { };
@@ -10649,6 +10653,8 @@ self: super: with self; {
 
   pypdf3 = callPackage ../development/python-modules/pypdf3 { };
 
+  pypdfium2-bin = callPackage ../development/python-modules/pypdfium2/bin.nix { };
+
   pypeg2 = callPackage ../development/python-modules/pypeg2 { };
 
   pyperclip = callPackage ../development/python-modules/pyperclip { };
