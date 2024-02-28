From: "Florian Warzecha" <liketechnik@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mdbook-pandoc: init at 0.5.0
Date: Wed, 28 Feb 2024 15:29:53 +0000
Message-ID: <292105.patch.4205f78fd140@nixpkgs.nixlore.dev>
In-Reply-To: <292105@nixpkgs.nixlore.dev>
References: <292105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292105/commits/4205f78fd1407d918a5f71e1dfcb34cdfb2a3284
X-GitHub-Login: liketechnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: binarycat <binarycat@envs.net>
---
 pkgs/by-name/md/mdbook-pandoc/package.nix | 60 +++++++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/md/mdbook-pandoc/package.nix

diff --git a/pkgs/by-name/md/mdbook-pandoc/package.nix b/pkgs/by-name/md/mdbook-pandoc/package.nix
new file mode 100644
index 000000000000..fb6d1dfd7e40
--- /dev/null
+++ b/pkgs/by-name/md/mdbook-pandoc/package.nix
@@ -0,0 +1,60 @@
+{ lib
+, fetchFromGitHub
+, makeWrapper
+, rustPlatform
+, pandoc
+, texliveSmall
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "mdbook-pandoc";
+  version = "0.5.0";
+
+  src = fetchFromGitHub {
+    owner = "max-heller";
+    repo = "mdbook-pandoc";
+    rev= "v${version}";
+    hash = "sha256-lsgvpS7OoIwANERWnPcBEqYvZAKKsrPoufJOXbXxOkg=";
+  };
+
+  cargoHash = "sha256-oBS2QWQJM4QrYJz37+mldAxI5XOVYMuOKqNiRgAGICs=";
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  # mdbook-pandoc calls pandoc at runtime
+  # perform the actual conversion.
+  # Use --suffix to allow overriding the actual pandoc
+  # binary used.
+  postInstall = ''
+    wrapProgram $out/bin/mdbook-pandoc \
+      --suffix PATH : ${lib.makeBinPath [ pandoc ]}
+  '';
+
+  nativeCheckInputs = [
+    pandoc
+    # some tests require pdflatex too
+    # (by targeting the pdf output format of pandoc)
+    texliveSmall
+  ];
+
+  checkFlags = [
+    # these tests require network access
+    "--skip remote_images"
+    "--skip cargo_book"
+    "--skip mdbook_guide"
+    "--skip nomicon"
+    "--skip rust_book"
+    "--skip rust_by_example"
+    "--skip rust_edition_guide"
+    "--skip rust_embedded"
+    "--skip rust_reference"
+    "--skip rustc_dev_guide"
+  ];
+
+  meta = with lib; {
+    description = "A mdbook backend powered by Pandoc.";
+    homepage = "https://github.com/max-heller/mdbook-pandoc";
+    license = [ licenses.asl20 /* or */ licenses.mit ];
+    maintainers = with maintainers; [ liketechnik ];
+  };
+}
