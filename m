From: "Brian McGillion" <bmg.avoin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mdbook: move to pkgs/by-name
Date: Sun, 16 Feb 2025 07:03:08 +0000
Message-ID: <382504.patch.cdd4bc0b5f3a@nixpkgs.nixlore.dev>
In-Reply-To: <382504@nixpkgs.nixlore.dev>
References: <382504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382504/commits/cdd4bc0b5f3a4d5b5b41bbae84dfa0830b03d1f0
X-GitHub-Login: brianmcgillion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Move most of the remaining mdbook packages to pkgs/by-name
directory.

Also cleanup the dependencies based on the comments here https://github.com/NixOS/nixpkgs/pull/357851#issuecomment-2495457678

Signed-off-by: Brian McGillion <bmg.avoin@gmail.com>
---
 pkgs/by-name/md/mdbook-admonish/package.nix | 32 ++++++++++++
 pkgs/by-name/md/mdbook-epub/package.nix     | 37 ++++++++++++++
 pkgs/by-name/md/mdbook-footnote/package.nix | 30 +++++++++++
 pkgs/by-name/md/mdbook-graphviz/package.nix | 37 ++++++++++++++
 pkgs/by-name/md/mdbook-katex/package.nix    | 29 +++++++++++
 pkgs/by-name/md/mdbook-mermaid/package.nix  | 32 ++++++++++++
 pkgs/by-name/md/mdbook-pdf/package.nix      | 46 +++++++++++++++++
 pkgs/by-name/md/mdbook-plantuml/package.nix | 47 +++++++++++++++++
 pkgs/by-name/md/mdbook-toc/package.nix      | 28 +++++++++++
 pkgs/tools/text/mdbook-admonish/default.nix | 36 -------------
 pkgs/tools/text/mdbook-epub/default.nix     | 50 ------------------
 pkgs/tools/text/mdbook-footnote/default.nix | 34 -------------
 pkgs/tools/text/mdbook-graphviz/default.nix | 41 ---------------
 pkgs/tools/text/mdbook-katex/default.nix    | 33 ------------
 pkgs/tools/text/mdbook-mermaid/default.nix  | 38 --------------
 pkgs/tools/text/mdbook-pdf/default.nix      | 56 ---------------------
 pkgs/tools/text/mdbook-plantuml/default.nix | 49 ------------------
 pkgs/tools/text/mdbook-toc/default.nix      | 32 ------------
 pkgs/top-level/all-packages.nix             | 42 ++--------------
 19 files changed, 321 insertions(+), 408 deletions(-)
 create mode 100644 pkgs/by-name/md/mdbook-admonish/package.nix
 create mode 100644 pkgs/by-name/md/mdbook-epub/package.nix
 create mode 100644 pkgs/by-name/md/mdbook-footnote/package.nix
 create mode 100644 pkgs/by-name/md/mdbook-graphviz/package.nix
 create mode 100644 pkgs/by-name/md/mdbook-katex/package.nix
 create mode 100644 pkgs/by-name/md/mdbook-mermaid/package.nix
 create mode 100644 pkgs/by-name/md/mdbook-pdf/package.nix
 create mode 100644 pkgs/by-name/md/mdbook-plantuml/package.nix
 create mode 100644 pkgs/by-name/md/mdbook-toc/package.nix
 delete mode 100644 pkgs/tools/text/mdbook-admonish/default.nix
 delete mode 100644 pkgs/tools/text/mdbook-epub/default.nix
 delete mode 100644 pkgs/tools/text/mdbook-footnote/default.nix
 delete mode 100644 pkgs/tools/text/mdbook-graphviz/default.nix
 delete mode 100644 pkgs/tools/text/mdbook-katex/default.nix
 delete mode 100644 pkgs/tools/text/mdbook-mermaid/default.nix
 delete mode 100644 pkgs/tools/text/mdbook-pdf/default.nix
 delete mode 100644 pkgs/tools/text/mdbook-plantuml/default.nix
 delete mode 100644 pkgs/tools/text/mdbook-toc/default.nix

diff --git a/pkgs/by-name/md/mdbook-admonish/package.nix b/pkgs/by-name/md/mdbook-admonish/package.nix
new file mode 100644
index 000000000000..1e41e3056248
--- /dev/null
+++ b/pkgs/by-name/md/mdbook-admonish/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "mdbook-admonish";
+  version = "1.18.0";
+
+  src = fetchFromGitHub {
+    owner = "tommilligan";
+    repo = pname;
+    tag = "v${version}";
+    hash = "sha256-GNQIOjgHCt3XPCzF0RjV9YStI8psLdHhTPuTkdgx8vA=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-GbXLlWHbLL7HbyuX223S/o1/+LwbK8FjL7lnEgVVn00=";
+
+  meta = {
+    description = "Preprocessor for mdbook to add Material Design admonishments";
+    mainProgram = "mdbook-admonish";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      jmgilman
+      Frostman
+      matthiasbeyer
+    ];
+    homepage = "https://github.com/tommilligan/mdbook-admonish";
+  };
+}
diff --git a/pkgs/by-name/md/mdbook-epub/package.nix b/pkgs/by-name/md/mdbook-epub/package.nix
new file mode 100644
index 000000000000..e172c27f7424
--- /dev/null
+++ b/pkgs/by-name/md/mdbook-epub/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  bzip2,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "mdbook-epub";
+  version = "0.4.37";
+
+  src = fetchFromGitHub {
+    owner = "michael-f-bryan";
+    repo = pname;
+    tag = version;
+    hash = "sha256-ddWClkeGabvqteVUtuwy4pWZGnarrKrIbuPEe62m6es=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-3R81PJCOFc22QDHH2BqGB9jjvEcMc1axoySSJLJD3wI=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ bzip2 ];
+
+  meta = {
+    description = "mdbook backend for generating an e-book in the EPUB format";
+    mainProgram = "mdbook-epub";
+    homepage = "https://michael-f-bryan.github.io/mdbook-epub";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [
+      yuu
+      matthiasbeyer
+    ];
+  };
+}
diff --git a/pkgs/by-name/md/mdbook-footnote/package.nix b/pkgs/by-name/md/mdbook-footnote/package.nix
new file mode 100644
index 000000000000..a5630089d293
--- /dev/null
+++ b/pkgs/by-name/md/mdbook-footnote/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "mdbook-footnote";
+  version = "0.1.1";
+
+  src = fetchFromGitHub {
+    owner = "daviddrysdale";
+    repo = "mdbook-footnote";
+    tag = "v${version}";
+    hash = "sha256-WUMgm1hwsU9BeheLfb8Di0AfvVQ6j92kXxH2SyG3ses=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-3tuejWMZlEAOgnBKEqZP2a72a8QP1yamfE/g2BJDEbg=";
+
+  meta = {
+    description = "Preprocessor for mdbook to support the inclusion of automatically numbered footnotes";
+    mainProgram = "mdbook-footnote";
+    homepage = "https://github.com/daviddrysdale/mdbook-footnote";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      brianmcgillion
+      matthiasbeyer
+    ];
+  };
+}
diff --git a/pkgs/by-name/md/mdbook-graphviz/package.nix b/pkgs/by-name/md/mdbook-graphviz/package.nix
new file mode 100644
index 000000000000..d0ceadc829d2
--- /dev/null
+++ b/pkgs/by-name/md/mdbook-graphviz/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  graphviz,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "mdbook-graphviz";
+  version = "0.2.1";
+
+  src = fetchFromGitHub {
+    owner = "dylanowen";
+    repo = pname;
+    # Upstream has rewritten tags before:
+    # https://github.com/dylanowen/mdbook-graphviz/issues/180
+    rev = "6e368ad745934fb9e10f224cfc0dc15d4f6fa114";
+    hash = "sha256-f02SOyU5REm+uP4/vB/1yG9M0Vg8ShF2hj5NKuh0jLU=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-A1pFifxshWynwA88iLTMOm21NKCH8fHl5nFiV4wEG8A=";
+
+  nativeCheckInputs = [ graphviz ];
+
+  meta = {
+    description = "Preprocessor for mdbook, rendering Graphviz graphs to HTML at build time";
+    mainProgram = "mdbook-graphviz";
+    homepage = "https://github.com/dylanowen/mdbook-graphviz";
+    changelog = "https://github.com/dylanowen/mdbook-graphviz/releases/tag/v${version}";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [
+      lovesegfault
+      matthiasbeyer
+    ];
+  };
+}
diff --git a/pkgs/by-name/md/mdbook-katex/package.nix b/pkgs/by-name/md/mdbook-katex/package.nix
new file mode 100644
index 000000000000..1771778f5f76
--- /dev/null
+++ b/pkgs/by-name/md/mdbook-katex/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  rustPlatform,
+  fetchCrate,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "mdbook-katex";
+  version = "0.9.2";
+
+  src = fetchCrate {
+    inherit pname version;
+    hash = "sha256-O2hFv/9pqrs8cSDvHLAUnXx4mX6TN8hvPLroWgoCgwE=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-EoWsjuvvWeAI3OnVRJQT2hwoYq4BNqqvitH9LT0XGnA=";
+
+  meta = {
+    description = "Preprocessor for mdbook, rendering LaTeX equations to HTML at build time";
+    mainProgram = "mdbook-katex";
+    homepage = "https://github.com/lzanini/${pname}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      lovesegfault
+      matthiasbeyer
+    ];
+  };
+}
diff --git a/pkgs/by-name/md/mdbook-mermaid/package.nix b/pkgs/by-name/md/mdbook-mermaid/package.nix
new file mode 100644
index 000000000000..6281a185465e
--- /dev/null
+++ b/pkgs/by-name/md/mdbook-mermaid/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "mdbook-mermaid";
+  version = "0.14.1";
+
+  src = fetchFromGitHub {
+    owner = "badboy";
+    repo = pname;
+    tag = "v${version}";
+    hash = "sha256-hqz2zUdDZjbe3nq4YpL68XJ64qpbjANag9S2uAM5nXg=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-yb4EWSl/mQp5q9fmYUq6UEdsknqfUx//BZ8IK/BVs7g=";
+
+  meta = {
+    description = "Preprocessor for mdbook to add mermaid.js support";
+    mainProgram = "mdbook-mermaid";
+    homepage = "https://github.com/badboy/mdbook-mermaid";
+    changelog = "https://github.com/badboy/mdbook-mermaid/blob/v${version}/CHANGELOG.md";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [
+      xrelkd
+      matthiasbeyer
+    ];
+  };
+}
diff --git a/pkgs/by-name/md/mdbook-pdf/package.nix b/pkgs/by-name/md/mdbook-pdf/package.nix
new file mode 100644
index 000000000000..7be57a06b55d
--- /dev/null
+++ b/pkgs/by-name/md/mdbook-pdf/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  fetchCrate,
+  rustPlatform,
+  pkg-config,
+  openssl,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "mdbook-pdf";
+  version = "0.1.10";
+
+  src = fetchCrate {
+    inherit pname version;
+    hash = "sha256-zRoO84ij7zF1I8ijXS/oApMKfS3e04+5/CgahAemqCA=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-cZNTfhrpuEoAXviog/qq2PWii/wycxxq5l/vFHW1f6k=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ openssl ];
+
+  # Stop downloading from the Internet to
+  # generate the Chrome Devtools Protocol
+  env.DOCS_RS = true;
+
+  # Stop formatting with rustfmt
+  env.DO_NOT_FORMAT = true;
+
+  # No test.
+  doCheck = false;
+
+  meta = {
+    description = "Backend for mdBook written in Rust for generating PDF";
+    mainProgram = "mdbook-pdf";
+    homepage = "https://github.com/HollowMan6/mdbook-pdf";
+    changelog = "https://github.com/HollowMan6/mdbook-pdf/releases/tag/v${version}";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [
+      hollowman6
+      matthiasbeyer
+    ];
+  };
+}
diff --git a/pkgs/by-name/md/mdbook-plantuml/package.nix b/pkgs/by-name/md/mdbook-plantuml/package.nix
new file mode 100644
index 000000000000..15ced4627992
--- /dev/null
+++ b/pkgs/by-name/md/mdbook-plantuml/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  fetchFromGitHub,
+  fetchpatch,
+  rustPlatform,
+  pkg-config,
+  openssl,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "mdbook-plantuml";
+  version = "0.8.0";
+
+  src = fetchFromGitHub {
+    owner = "sytsereitsma";
+    repo = pname;
+    tag = "v${version}";
+    hash = "sha256-26epwn6j/ZeMAphiFsrLjS0KIewvElr7V3p/EDr4Uqk=";
+  };
+
+  cargoPatches = [
+    # https://github.com/sytsereitsma/mdbook-plantuml/pull/60
+    (fetchpatch {
+      name = "update-mdbook-for-rust-1.64.patch";
+      url = "https://github.com/sytsereitsma/mdbook-plantuml/commit/a1c7fdaff65fbbcc086006f6d180b27e180739e7.patch";
+      hash = "sha256-KXFQxogR6SaoX8snsSYMA8gn1FrQVKMl5l8khxB09WE=";
+    })
+  ];
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-JI5UdLb2ZcPcAIvprVdpQRGMzc0Qu0awIUpMjNyaAPQ=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ openssl ];
+
+  meta = {
+    description = "mdBook preprocessor to render PlantUML diagrams to png images in the book output directory";
+    mainProgram = "mdbook-plantuml";
+    homepage = "https://github.com/sytsereitsma/mdbook-plantuml";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      jcouyang
+      matthiasbeyer
+    ];
+  };
+}
diff --git a/pkgs/by-name/md/mdbook-toc/package.nix b/pkgs/by-name/md/mdbook-toc/package.nix
new file mode 100644
index 000000000000..86cbc65de72a
--- /dev/null
+++ b/pkgs/by-name/md/mdbook-toc/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "mdbook-toc";
+  version = "0.14.2";
+
+  src = fetchFromGitHub {
+    owner = "badboy";
+    repo = pname;
+    tag = version;
+    sha256 = "sha256-OFNp+kFDafYbzqb7xfPTO885cAjgWfNeDvUPDKq5GJU=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-0x/x3TRwRinQ/uLCQoRrJOE/mc2snkL/MCz76nQqb5E=";
+
+  meta = {
+    description = "Preprocessor for mdbook to add inline Table of Contents support";
+    mainProgram = "mdbook-toc";
+    homepage = "https://github.com/badboy/mdbook-toc";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ matthiasbeyer ];
+  };
+}
diff --git a/pkgs/tools/text/mdbook-admonish/default.nix b/pkgs/tools/text/mdbook-admonish/default.nix
deleted file mode 100644
index e38687e819b6..000000000000
--- a/pkgs/tools/text/mdbook-admonish/default.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  rustPlatform,
-  CoreServices,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "mdbook-admonish";
-  version = "1.18.0";
-
-  src = fetchFromGitHub {
-    owner = "tommilligan";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-GNQIOjgHCt3XPCzF0RjV9YStI8psLdHhTPuTkdgx8vA=";
-  };
-
-  useFetchCargoVendor = true;
-  cargoHash = "sha256-GbXLlWHbLL7HbyuX223S/o1/+LwbK8FjL7lnEgVVn00=";
-
-  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ CoreServices ];
-
-  meta = with lib; {
-    description = "Preprocessor for mdbook to add Material Design admonishments";
-    mainProgram = "mdbook-admonish";
-    license = licenses.mit;
-    maintainers = with maintainers; [
-      jmgilman
-      Frostman
-      matthiasbeyer
-    ];
-    homepage = "https://github.com/tommilligan/mdbook-admonish";
-  };
-}
diff --git a/pkgs/tools/text/mdbook-epub/default.nix b/pkgs/tools/text/mdbook-epub/default.nix
deleted file mode 100644
index c6731a27fade..000000000000
--- a/pkgs/tools/text/mdbook-epub/default.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{
-  lib,
-  stdenv,
-  rustPlatform,
-  fetchFromGitHub,
-  pkg-config,
-  bzip2,
-  CoreServices,
-}:
-
-let
-  pname = "mdbook-epub";
-  version = "0.4.37";
-in
-rustPlatform.buildRustPackage {
-  inherit pname version;
-
-  src = fetchFromGitHub {
-    owner = "michael-f-bryan";
-    repo = pname;
-    rev = version;
-    hash = "sha256-ddWClkeGabvqteVUtuwy4pWZGnarrKrIbuPEe62m6es=";
-  };
-
-  useFetchCargoVendor = true;
-  cargoHash = "sha256-3R81PJCOFc22QDHH2BqGB9jjvEcMc1axoySSJLJD3wI=";
-
-  nativeBuildInputs = [
-    pkg-config
-  ];
-
-  buildInputs =
-    [
-      bzip2
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      CoreServices
-    ];
-
-  meta = with lib; {
-    description = "mdbook backend for generating an e-book in the EPUB format";
-    mainProgram = "mdbook-epub";
-    homepage = "https://michael-f-bryan.github.io/mdbook-epub";
-    license = licenses.mpl20;
-    maintainers = with maintainers; [
-      yuu
-      matthiasbeyer
-    ];
-  };
-}
diff --git a/pkgs/tools/text/mdbook-footnote/default.nix b/pkgs/tools/text/mdbook-footnote/default.nix
deleted file mode 100644
index 0559edf0488a..000000000000
--- a/pkgs/tools/text/mdbook-footnote/default.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  rustPlatform,
-  CoreServices,
-}:
-rustPlatform.buildRustPackage rec {
-  pname = "mdbook-footnote";
-  version = "0.1.1";
-
-  src = fetchFromGitHub {
-    owner = "daviddrysdale";
-    repo = "mdbook-footnote";
-    rev = "v${version}";
-    hash = "sha256-WUMgm1hwsU9BeheLfb8Di0AfvVQ6j92kXxH2SyG3ses=";
-  };
-
-  useFetchCargoVendor = true;
-  cargoHash = "sha256-3tuejWMZlEAOgnBKEqZP2a72a8QP1yamfE/g2BJDEbg=";
-
-  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ CoreServices ];
-
-  meta = with lib; {
-    description = "Preprocessor for mdbook to support the inclusion of automatically numbered footnotes";
-    mainProgram = "mdbook-footnote";
-    homepage = "https://github.com/daviddrysdale/mdbook-footnote";
-    license = licenses.asl20;
-    maintainers = with maintainers; [
-      brianmcgillion
-      matthiasbeyer
-    ];
-  };
-}
diff --git a/pkgs/tools/text/mdbook-graphviz/default.nix b/pkgs/tools/text/mdbook-graphviz/default.nix
deleted file mode 100644
index 253b579bb191..000000000000
--- a/pkgs/tools/text/mdbook-graphviz/default.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  rustPlatform,
-  CoreServices,
-  graphviz,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "mdbook-graphviz";
-  version = "0.2.1";
-
-  src = fetchFromGitHub {
-    owner = "dylanowen";
-    repo = pname;
-    # Upstream has rewritten tags before:
-    # https://github.com/dylanowen/mdbook-graphviz/issues/180
-    rev = "6e368ad745934fb9e10f224cfc0dc15d4f6fa114";
-    hash = "sha256-f02SOyU5REm+uP4/vB/1yG9M0Vg8ShF2hj5NKuh0jLU=";
-  };
-
-  useFetchCargoVendor = true;
-  cargoHash = "sha256-A1pFifxshWynwA88iLTMOm21NKCH8fHl5nFiV4wEG8A=";
-
-  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ CoreServices ];
-
-  nativeCheckInputs = [ graphviz ];
-
-  meta = with lib; {
-    description = "Preprocessor for mdbook, rendering Graphviz graphs to HTML at build time";
-    mainProgram = "mdbook-graphviz";
-    homepage = "https://github.com/dylanowen/mdbook-graphviz";
-    changelog = "https://github.com/dylanowen/mdbook-graphviz/releases/tag/v${version}";
-    license = [ licenses.mpl20 ];
-    maintainers = with maintainers; [
-      lovesegfault
-      matthiasbeyer
-    ];
-  };
-}
diff --git a/pkgs/tools/text/mdbook-katex/default.nix b/pkgs/tools/text/mdbook-katex/default.nix
deleted file mode 100644
index 260dcccd3e01..000000000000
--- a/pkgs/tools/text/mdbook-katex/default.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  fetchCrate,
-  stdenv,
-  CoreServices,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "mdbook-katex";
-  version = "0.9.2";
-
-  src = fetchCrate {
-    inherit pname version;
-    hash = "sha256-O2hFv/9pqrs8cSDvHLAUnXx4mX6TN8hvPLroWgoCgwE=";
-  };
-
-  useFetchCargoVendor = true;
-  cargoHash = "sha256-EoWsjuvvWeAI3OnVRJQT2hwoYq4BNqqvitH9LT0XGnA=";
-
-  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ CoreServices ];
-
-  meta = with lib; {
-    description = "Preprocessor for mdbook, rendering LaTeX equations to HTML at build time";
-    mainProgram = "mdbook-katex";
-    homepage = "https://github.com/lzanini/${pname}";
-    license = [ licenses.mit ];
-    maintainers = with maintainers; [
-      lovesegfault
-      matthiasbeyer
-    ];
-  };
-}
diff --git a/pkgs/tools/text/mdbook-mermaid/default.nix b/pkgs/tools/text/mdbook-mermaid/default.nix
deleted file mode 100644
index 8afaa0b1b00d..000000000000
--- a/pkgs/tools/text/mdbook-mermaid/default.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  rustPlatform,
-  CoreServices,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "mdbook-mermaid";
-  version = "0.14.1";
-
-  src = fetchFromGitHub {
-    owner = "badboy";
-    repo = pname;
-    tag = "v${version}";
-    hash = "sha256-hqz2zUdDZjbe3nq4YpL68XJ64qpbjANag9S2uAM5nXg=";
-  };
-
-  useFetchCargoVendor = true;
-  cargoHash = "sha256-yb4EWSl/mQp5q9fmYUq6UEdsknqfUx//BZ8IK/BVs7g=";
-
-  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
-    CoreServices
-  ];
-
-  meta = with lib; {
-    description = "Preprocessor for mdbook to add mermaid.js support";
-    mainProgram = "mdbook-mermaid";
-    homepage = "https://github.com/badboy/mdbook-mermaid";
-    changelog = "https://github.com/badboy/mdbook-mermaid/blob/v${version}/CHANGELOG.md";
-    license = licenses.mpl20;
-    maintainers = with maintainers; [
-      xrelkd
-      matthiasbeyer
-    ];
-  };
-}
diff --git a/pkgs/tools/text/mdbook-pdf/default.nix b/pkgs/tools/text/mdbook-pdf/default.nix
deleted file mode 100644
index 2abc8e53a1a2..000000000000
--- a/pkgs/tools/text/mdbook-pdf/default.nix
+++ /dev/null
@@ -1,56 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchCrate,
-  rustPlatform,
-  pkg-config,
-  openssl,
-  CoreServices,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "mdbook-pdf";
-  version = "0.1.10";
-
-  src = fetchCrate {
-    inherit pname version;
-    hash = "sha256-zRoO84ij7zF1I8ijXS/oApMKfS3e04+5/CgahAemqCA=";
-  };
-
-  useFetchCargoVendor = true;
-  cargoHash = "sha256-cZNTfhrpuEoAXviog/qq2PWii/wycxxq5l/vFHW1f6k=";
-
-  nativeBuildInputs = [
-    pkg-config
-  ];
-
-  buildInputs =
-    [
-      openssl
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      CoreServices
-    ];
-
-  # Stop downloading from the Internet to
-  # generate the Chrome Devtools Protocol
-  env.DOCS_RS = true;
-
-  # Stop formatting with rustfmt
-  env.DO_NOT_FORMAT = true;
-
-  # No test.
-  doCheck = false;
-
-  meta = with lib; {
-    description = "Backend for mdBook written in Rust for generating PDF";
-    mainProgram = "mdbook-pdf";
-    homepage = "https://github.com/HollowMan6/mdbook-pdf";
-    changelog = "https://github.com/HollowMan6/mdbook-pdf/releases/tag/v${version}";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [
-      hollowman6
-      matthiasbeyer
-    ];
-  };
-}
diff --git a/pkgs/tools/text/mdbook-plantuml/default.nix b/pkgs/tools/text/mdbook-plantuml/default.nix
deleted file mode 100644
index 8e844b8f1095..000000000000
--- a/pkgs/tools/text/mdbook-plantuml/default.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  fetchpatch,
-  stdenv,
-  rustPlatform,
-  pkg-config,
-  openssl,
-  CoreServices,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "mdbook-plantuml";
-  version = "0.8.0";
-
-  src = fetchFromGitHub {
-    owner = "sytsereitsma";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-26epwn6j/ZeMAphiFsrLjS0KIewvElr7V3p/EDr4Uqk=";
-  };
-
-  cargoPatches = [
-    # https://github.com/sytsereitsma/mdbook-plantuml/pull/60
-    (fetchpatch {
-      name = "update-mdbook-for-rust-1.64.patch";
-      url = "https://github.com/sytsereitsma/mdbook-plantuml/commit/a1c7fdaff65fbbcc086006f6d180b27e180739e7.patch";
-      hash = "sha256-KXFQxogR6SaoX8snsSYMA8gn1FrQVKMl5l8khxB09WE=";
-    })
-  ];
-
-  useFetchCargoVendor = true;
-  cargoHash = "sha256-JI5UdLb2ZcPcAIvprVdpQRGMzc0Qu0awIUpMjNyaAPQ=";
-
-  nativeBuildInputs = [ pkg-config ];
-
-  buildInputs = [ openssl ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ CoreServices ];
-
-  meta = with lib; {
-    description = "mdBook preprocessor to render PlantUML diagrams to png images in the book output directory";
-    mainProgram = "mdbook-plantuml";
-    homepage = "https://github.com/sytsereitsma/mdbook-plantuml";
-    license = [ licenses.mit ];
-    maintainers = with maintainers; [
-      jcouyang
-      matthiasbeyer
-    ];
-  };
-}
diff --git a/pkgs/tools/text/mdbook-toc/default.nix b/pkgs/tools/text/mdbook-toc/default.nix
deleted file mode 100644
index 5f5c1b289899..000000000000
--- a/pkgs/tools/text/mdbook-toc/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  rustPlatform,
-  CoreServices,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "mdbook-toc";
-  version = "0.14.2";
-
-  src = fetchFromGitHub {
-    owner = "badboy";
-    repo = pname;
-    rev = version;
-    sha256 = "sha256-OFNp+kFDafYbzqb7xfPTO885cAjgWfNeDvUPDKq5GJU=";
-  };
-
-  useFetchCargoVendor = true;
-  cargoHash = "sha256-0x/x3TRwRinQ/uLCQoRrJOE/mc2snkL/MCz76nQqb5E=";
-
-  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ CoreServices ];
-
-  meta = with lib; {
-    description = "Preprocessor for mdbook to add inline Table of Contents support";
-    mainProgram = "mdbook-toc";
-    homepage = "https://github.com/badboy/mdbook-toc";
-    license = [ licenses.mpl20 ];
-    maintainers = with maintainers; [ matthiasbeyer ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d1fad5c7dcd1..8d778c0f8b30 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3975,51 +3975,15 @@ with pkgs;
 
   md2pdf = with python3Packages; toPythonApplication md2pdf;
 
-  mdbook-epub = callPackage ../tools/text/mdbook-epub {
-    inherit (darwin.apple_sdk.frameworks) CoreServices;
-  };
-
-  mdbook-graphviz = callPackage ../tools/text/mdbook-graphviz {
-    inherit (darwin.apple_sdk.frameworks) CoreServices;
-  };
-
-  mdbook-katex = callPackage ../tools/text/mdbook-katex {
-    inherit (darwin.apple_sdk.frameworks) CoreServices;
+  mdcat = callPackage ../tools/text/mdcat {
+    inherit (darwin.apple_sdk.frameworks) Security SystemConfiguration;
+    inherit (python3Packages) ansi2html;
   };
 
   mdbook-linkcheck = callPackage ../tools/text/mdbook-linkcheck {
     inherit (darwin.apple_sdk.frameworks) Security;
   };
 
-  mdbook-mermaid = callPackage ../tools/text/mdbook-mermaid {
-    inherit (darwin.apple_sdk.frameworks) CoreServices;
-  };
-
-  mdbook-pdf = callPackage ../tools/text/mdbook-pdf {
-    inherit (darwin.apple_sdk.frameworks) CoreServices;
-  };
-
-  mdbook-plantuml = callPackage ../tools/text/mdbook-plantuml {
-    inherit (darwin.apple_sdk.frameworks) CoreServices;
-  };
-
-  mdbook-toc = callPackage ../tools/text/mdbook-toc {
-    inherit (darwin.apple_sdk.frameworks) CoreServices;
-  };
-
-  mdbook-admonish = callPackage ../tools/text/mdbook-admonish {
-    inherit (darwin.apple_sdk.frameworks) CoreServices;
-  };
-
-  mdbook-footnote = callPackage ../tools/text/mdbook-footnote {
-    inherit (darwin.apple_sdk.frameworks) CoreServices;
-  };
-
-  mdcat = callPackage ../tools/text/mdcat {
-    inherit (darwin.apple_sdk.frameworks) Security SystemConfiguration;
-    inherit (python3Packages) ansi2html;
-  };
-
   medfile = callPackage ../development/libraries/medfile {
     hdf5 = hdf5.override { usev110Api = true; };
   };
