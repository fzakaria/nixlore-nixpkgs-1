From: "Luc Perkins" <lucperkins@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Move lucperkins packages into by-name
Date: Fri, 03 May 2024 18:37:56 +0000
Message-ID: <308863.patch.1271860b5eb3@nixpkgs.nixlore.dev>
In-Reply-To: <308863@nixpkgs.nixlore.dev>
References: <308863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308863/commits/1271860b5eb39783f3bba73bcebc9592da2d181f
X-GitHub-Login: lucperkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/logging/humioctl/default.nix | 33 ----------
 pkgs/by-name/as/assemblyscript/package.nix    | 25 ++++++++
 pkgs/by-name/ca/cargo-profiler/package.nix    | 34 ++++++++++
 pkgs/by-name/ca/cargo-wasi/package.nix        | 39 ++++++++++++
 pkgs/by-name/da/dapr-cli/package.nix          | 48 ++++++++++++++
 pkgs/by-name/do/doppler/package.nix           | 49 +++++++++++++++
 pkgs/by-name/ec/eclint/package.nix            | 29 +++++++++
 pkgs/by-name/hu/humioctl/package.nix          | 33 ++++++++++
 pkgs/by-name/oh/oh-my-posh/package.nix        | 62 +++++++++++++++++++
 pkgs/by-name/pr/protoc-gen-rust/package.nix   | 30 +++++++++
 pkgs/by-name/re/refinery-cli/package.nix      | 28 +++++++++
 pkgs/by-name/tw/twiggy/package.nix            | 23 +++++++
 pkgs/by-name/up/upbound/package.nix           | 32 ++++++++++
 pkgs/by-name/wa/wapm/package.nix              | 38 ++++++++++++
 pkgs/by-name/wi/wizer/package.nix             | 45 ++++++++++++++
 .../compilers/assemblyscript/default.nix      | 25 --------
 pkgs/development/tools/dapr/cli/default.nix   | 48 --------------
 pkgs/development/tools/eclint/default.nix     | 29 ---------
 pkgs/development/tools/oh-my-posh/default.nix | 62 -------------------
 .../tools/protoc-gen-rust/default.nix         | 30 ---------
 .../tools/refinery-cli/default.nix            | 28 ---------
 .../tools/rust/cargo-profiler/default.nix     | 34 ----------
 .../tools/rust/cargo-wasi/default.nix         | 39 ------------
 pkgs/development/tools/twiggy/default.nix     | 23 -------
 pkgs/development/tools/upbound/default.nix    | 32 ----------
 pkgs/development/tools/wizer/default.nix      | 45 --------------
 .../package-management/wapm/cli/default.nix   | 39 ------------
 pkgs/tools/security/doppler/default.nix       | 49 ---------------
 pkgs/top-level/all-packages.nix               | 30 ---------
 29 files changed, 515 insertions(+), 546 deletions(-)
 delete mode 100644 pkgs/applications/logging/humioctl/default.nix
 create mode 100644 pkgs/by-name/as/assemblyscript/package.nix
 create mode 100644 pkgs/by-name/ca/cargo-profiler/package.nix
 create mode 100644 pkgs/by-name/ca/cargo-wasi/package.nix
 create mode 100644 pkgs/by-name/da/dapr-cli/package.nix
 create mode 100644 pkgs/by-name/do/doppler/package.nix
 create mode 100644 pkgs/by-name/ec/eclint/package.nix
 create mode 100644 pkgs/by-name/hu/humioctl/package.nix
 create mode 100644 pkgs/by-name/oh/oh-my-posh/package.nix
 create mode 100644 pkgs/by-name/pr/protoc-gen-rust/package.nix
 create mode 100644 pkgs/by-name/re/refinery-cli/package.nix
 create mode 100644 pkgs/by-name/tw/twiggy/package.nix
 create mode 100644 pkgs/by-name/up/upbound/package.nix
 create mode 100644 pkgs/by-name/wa/wapm/package.nix
 create mode 100644 pkgs/by-name/wi/wizer/package.nix
 delete mode 100644 pkgs/development/compilers/assemblyscript/default.nix
 delete mode 100644 pkgs/development/tools/dapr/cli/default.nix
 delete mode 100644 pkgs/development/tools/eclint/default.nix
 delete mode 100644 pkgs/development/tools/oh-my-posh/default.nix
 delete mode 100644 pkgs/development/tools/protoc-gen-rust/default.nix
 delete mode 100644 pkgs/development/tools/refinery-cli/default.nix
 delete mode 100644 pkgs/development/tools/rust/cargo-profiler/default.nix
 delete mode 100644 pkgs/development/tools/rust/cargo-wasi/default.nix
 delete mode 100644 pkgs/development/tools/twiggy/default.nix
 delete mode 100644 pkgs/development/tools/upbound/default.nix
 delete mode 100644 pkgs/development/tools/wizer/default.nix
 delete mode 100644 pkgs/tools/package-management/wapm/cli/default.nix
 delete mode 100644 pkgs/tools/security/doppler/default.nix

diff --git a/pkgs/applications/logging/humioctl/default.nix b/pkgs/applications/logging/humioctl/default.nix
deleted file mode 100644
index d9f780c0b3a2..000000000000
--- a/pkgs/applications/logging/humioctl/default.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{ buildGoModule, fetchFromGitHub, installShellFiles, lib }:
-
-buildGoModule rec {
-  pname = "humioctl";
-  version = "0.32.3";
-
-  src = fetchFromGitHub {
-    owner = "humio";
-    repo = "cli";
-    rev = "v${version}";
-    hash = "sha256-MaBJL/3TZYmXjwt5/WmBBTXVhlJ6oyCgm+Lb8id6J3c=";
-  };
-
-  vendorHash = "sha256-FAy0LNmesEDgS3JTz5DPd8vkR5CHHhAbms++N8TQApA=";
-
-  ldflags = [ "-s" "-w" "-X main.version=${version}" ];
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  postInstall = ''
-    installShellCompletion --cmd humioctl \
-      --bash <($out/bin/humioctl completion bash) \
-      --zsh <($out/bin/humioctl completion zsh)
-  '';
-
-  meta = with lib; {
-    homepage = "https://github.com/humio/cli";
-    description = "A CLI for managing and sending data to Humio";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ lucperkins ];
-    mainProgram = "humioctl";
-  };
-}
diff --git a/pkgs/by-name/as/assemblyscript/package.nix b/pkgs/by-name/as/assemblyscript/package.nix
new file mode 100644
index 000000000000..b0fd15d47941
--- /dev/null
+++ b/pkgs/by-name/as/assemblyscript/package.nix
@@ -0,0 +1,25 @@
+{ lib
+, buildNpmPackage
+, fetchFromGitHub
+}:
+
+buildNpmPackage rec {
+  pname = "assemblyscript";
+  version = "0.27.23";
+
+  src = fetchFromGitHub {
+    owner = "AssemblyScript";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-pKb46AfL5MGKiH1AjyPeHw7ZeLnIiPYmf8b2bOkuRe0=";
+  };
+
+  npmDepsHash = "sha256-io/3T0LE1kupjtMg8rpQlRmIn048X0jqhKKj/W7Ilo0=";
+
+  meta = with lib; {
+    homepage = "https://github.com/AssemblyScript/${pname}";
+    description = "A TypeScript-like language for WebAssembly";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ lucperkins ];
+  };
+}
diff --git a/pkgs/by-name/ca/cargo-profiler/package.nix b/pkgs/by-name/ca/cargo-profiler/package.nix
new file mode 100644
index 000000000000..595bf6d8d032
--- /dev/null
+++ b/pkgs/by-name/ca/cargo-profiler/package.nix
@@ -0,0 +1,34 @@
+{ fetchFromGitHub
+, lib
+, rustPlatform }:
+
+let
+  # Constants
+  pname = "cargo-profiler";
+  owner = "svenstaro";
+
+  # Version-specific variables
+  version = "0.2.0";
+  rev = "0a8ab772fd5c0f1579e4847c5d05aa443ffa2bc8";
+  sha256 = "sha256-ZRAbvSMrPtgaWy9RwlykQ3iiPxHCMh/tS5p67/4XqqA=";
+  cargoSha256 = "sha256-qt3S6ZcLEP9ZQoP5+kSQdmBlxdMgGUqLszdU7JkFNVI=";
+
+  inherit (rustPlatform) buildRustPackage;
+in buildRustPackage rec {
+  inherit pname version;
+
+  src = fetchFromGitHub {
+    inherit owner rev sha256;
+    repo = pname;
+  };
+
+  inherit cargoSha256;
+
+  meta = with lib; {
+    description = "Cargo subcommand for profiling Rust binaries";
+    mainProgram = "cargo-profiler";
+    homepage = "https://github.com/svenstaro/cargo-profiler";
+    license = licenses.mit;
+    maintainers = with maintainers; [ lucperkins ];
+  };
+}
diff --git a/pkgs/by-name/ca/cargo-wasi/package.nix b/pkgs/by-name/ca/cargo-wasi/package.nix
new file mode 100644
index 000000000000..8e688c28cad0
--- /dev/null
+++ b/pkgs/by-name/ca/cargo-wasi/package.nix
@@ -0,0 +1,39 @@
+{ lib
+, rustPlatform
+, fetchCrate
+, pkg-config
+, stdenv
+, openssl
+, darwin
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "cargo-wasi";
+  version = "0.1.28";
+
+  src = fetchCrate {
+    inherit version;
+    pname = "cargo-wasi-src";
+    sha256 = "sha256-fmQ23BtcBUPNcgZgvNq85iqdY6WRUhqwAp4aIobqMIw=";
+  };
+
+  cargoHash = "sha256-yXtxznUp2gECq2CvRByiFzbTjYtWvTheDjGoynJWb+o=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = lib.optionals stdenv.isLinux [ openssl ]
+    ++ lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [ Security ]);
+
+  # Checks need to be disabled here because the current test suite makes assumptions
+  # about the surrounding environment that aren't Nix friendly. See these lines for specifics:
+  # https://github.com/bytecodealliance/cargo-wasi/blob/0.1.28/tests/tests/support.rs#L13-L18
+  doCheck = false;
+
+  meta = with lib; {
+    description = "A lightweight Cargo subcommand to build code for the wasm32-wasi target";
+    mainProgram = "cargo-wasi";
+    homepage = "https://bytecodealliance.github.io/cargo-wasi";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ lucperkins ];
+  };
+}
diff --git a/pkgs/by-name/da/dapr-cli/package.nix b/pkgs/by-name/da/dapr-cli/package.nix
new file mode 100644
index 000000000000..a672b9637e33
--- /dev/null
+++ b/pkgs/by-name/da/dapr-cli/package.nix
@@ -0,0 +1,48 @@
+{ buildGoModule, fetchFromGitHub, installShellFiles, lib }:
+
+buildGoModule rec {
+  pname = "dapr-cli";
+  version = "1.13.0";
+
+  src = fetchFromGitHub {
+    owner = "dapr";
+    repo = "cli";
+    rev = "v${version}";
+    sha256 = "sha256-nR9+6glX0oUJZq32XxyV4aVjfjVlNycZvMNaVHy+Q1s=";
+  };
+
+  vendorHash = "sha256-kFmoNd40YxUXVXk0F1Bf77KS5AM0jjOTwTjM5pYKkv4=";
+
+  proxyVendor = true;
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  subPackages = [ "." ];
+
+  preCheck = ''
+    export HOME=$(mktemp -d)
+  '';
+
+  ldflags = [
+    "-X main.version=${version}"
+    "-X main.apiVersion=1.0"
+    "-X github.com/dapr/cli/pkg/standalone.gitcommit=${src.rev}"
+    "-X github.com/dapr/cli/pkg/standalone.gitversion=${version}"
+  ];
+
+  postInstall = ''
+    mv $out/bin/cli $out/bin/dapr
+
+    installShellCompletion --cmd dapr \
+      --bash <($out/bin/dapr completion bash) \
+      --zsh <($out/bin/dapr completion zsh)
+  '';
+
+  meta = with lib; {
+    description = "A CLI for managing Dapr, the distributed application runtime";
+    homepage = "https://dapr.io";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ joshvanl lucperkins ];
+    mainProgram = "dapr";
+  };
+}
diff --git a/pkgs/by-name/do/doppler/package.nix b/pkgs/by-name/do/doppler/package.nix
new file mode 100644
index 000000000000..cdeb12f08de2
--- /dev/null
+++ b/pkgs/by-name/do/doppler/package.nix
@@ -0,0 +1,49 @@
+{ buildGoModule
+, doppler
+, fetchFromGitHub
+, installShellFiles
+, lib
+, testers
+}:
+
+buildGoModule rec {
+  pname = "doppler";
+  version = "3.68.0";
+
+  src = fetchFromGitHub {
+    owner = "dopplerhq";
+    repo = "cli";
+    rev = version;
+    sha256 = "sha256-IKfLoCFJOGE200Mef660CQNMukEmpgIWo6ngOYvX5Hw=";
+  };
+
+  vendorHash = "sha256-NUHWKPszQH/pvnA+j65+bJ6t+C0FDRRbTviqkYztpE4=";
+
+  ldflags = [
+    "-s -w"
+    "-X github.com/DopplerHQ/cli/pkg/version.ProgramVersion=v${version}"
+  ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = ''
+    mv $out/bin/cli $out/bin/doppler
+    installShellCompletion --cmd doppler \
+      --bash <($out/bin/doppler completion bash) \
+      --fish <($out/bin/doppler completion fish) \
+      --zsh <($out/bin/doppler completion zsh)
+  '';
+
+  passthru.tests.version = testers.testVersion {
+    package = doppler;
+    version = "v${version}";
+  };
+
+  meta = with lib; {
+    description = "The official CLI for interacting with your Doppler Enclave secrets and configuration";
+    mainProgram = "doppler";
+    homepage = "https://doppler.com";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ lucperkins ];
+  };
+}
diff --git a/pkgs/by-name/ec/eclint/package.nix b/pkgs/by-name/ec/eclint/package.nix
new file mode 100644
index 000000000000..3f449489743a
--- /dev/null
+++ b/pkgs/by-name/ec/eclint/package.nix
@@ -0,0 +1,29 @@
+{ lib
+, buildGoModule
+, fetchFromGitLab
+}:
+
+buildGoModule
+rec {
+  pname = "eclint";
+  version = "0.5.0";
+
+  src = fetchFromGitLab {
+    owner = "greut";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-x0dBiRHaDxKrTCR2RfP2/bpBo6xewu8FX7Bv4ugaUAY=";
+  };
+
+  vendorHash = "sha256-aNQuALDe37lsmTGpClIBOQJlL0NFSAZCgcmTjx0kP+U=";
+
+  ldflags = [ "-X main.version=${version}" ];
+
+  meta = with lib; {
+    homepage = "https://gitlab.com/greut/eclint";
+    description = "EditorConfig linter written in Go";
+    mainProgram = "eclint";
+    license = licenses.mit;
+    maintainers = with maintainers; [ lucperkins ];
+  };
+}
diff --git a/pkgs/by-name/hu/humioctl/package.nix b/pkgs/by-name/hu/humioctl/package.nix
new file mode 100644
index 000000000000..d9f780c0b3a2
--- /dev/null
+++ b/pkgs/by-name/hu/humioctl/package.nix
@@ -0,0 +1,33 @@
+{ buildGoModule, fetchFromGitHub, installShellFiles, lib }:
+
+buildGoModule rec {
+  pname = "humioctl";
+  version = "0.32.3";
+
+  src = fetchFromGitHub {
+    owner = "humio";
+    repo = "cli";
+    rev = "v${version}";
+    hash = "sha256-MaBJL/3TZYmXjwt5/WmBBTXVhlJ6oyCgm+Lb8id6J3c=";
+  };
+
+  vendorHash = "sha256-FAy0LNmesEDgS3JTz5DPd8vkR5CHHhAbms++N8TQApA=";
+
+  ldflags = [ "-s" "-w" "-X main.version=${version}" ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = ''
+    installShellCompletion --cmd humioctl \
+      --bash <($out/bin/humioctl completion bash) \
+      --zsh <($out/bin/humioctl completion zsh)
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/humio/cli";
+    description = "A CLI for managing and sending data to Humio";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ lucperkins ];
+    mainProgram = "humioctl";
+  };
+}
diff --git a/pkgs/by-name/oh/oh-my-posh/package.nix b/pkgs/by-name/oh/oh-my-posh/package.nix
new file mode 100644
index 000000000000..c2dd4cb8e5c6
--- /dev/null
+++ b/pkgs/by-name/oh/oh-my-posh/package.nix
@@ -0,0 +1,62 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+, installShellFiles
+}:
+
+buildGoModule rec {
+  pname = "oh-my-posh";
+  version = "19.24.3";
+
+  src = fetchFromGitHub {
+    owner = "jandedobbeleer";
+    repo = pname;
+    rev = "refs/tags/v${version}";
+    hash = "sha256-sgtMK1ccf1rX5ZdQpTRClxx112eOFV+BWyTIpMlzLVA=";
+  };
+
+  vendorHash = "sha256-iSbQn86b1xZwlyo5nKYI7LEH5AyWCw7MLgD3Q0mtFfk=";
+
+  sourceRoot = "${src.name}/src";
+
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/jandedobbeleer/oh-my-posh/src/build.Version=${version}"
+    "-X github.com/jandedobbeleer/oh-my-posh/src/build.Date=1970-01-01T00:00:00Z"
+  ];
+
+  tags = [
+    "netgo"
+    "osusergo"
+    "static_build"
+  ];
+
+  postPatch = ''
+    # these tests requires internet access
+    rm engine/image_test.go engine/migrate_glyphs_test.go
+  '';
+
+  postInstall = ''
+    mv $out/bin/{src,oh-my-posh}
+    mkdir -p $out/share/oh-my-posh
+    cp -r ${src}/themes $out/share/oh-my-posh/
+    installShellCompletion --cmd oh-my-posh \
+      --bash <($out/bin/oh-my-posh completion bash) \
+      --fish <($out/bin/oh-my-posh completion fish) \
+      --zsh <($out/bin/oh-my-posh completion zsh)
+  '';
+
+  meta = with lib; {
+    description = "A prompt theme engine for any shell";
+    mainProgram = "oh-my-posh";
+    homepage = "https://ohmyposh.dev";
+    changelog = "https://github.com/JanDeDobbeleer/oh-my-posh/releases/tag/v${version}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ lucperkins urandom ];
+  };
+}
diff --git a/pkgs/by-name/pr/protoc-gen-rust/package.nix b/pkgs/by-name/pr/protoc-gen-rust/package.nix
new file mode 100644
index 000000000000..bba32dd81a4e
--- /dev/null
+++ b/pkgs/by-name/pr/protoc-gen-rust/package.nix
@@ -0,0 +1,30 @@
+{ fetchCrate
+, lib
+, rustPlatform
+, protobuf
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "protoc-gen-rust";
+  version = "3.2.0";
+
+  src = fetchCrate {
+    inherit version;
+    pname = "protobuf-codegen";
+    sha256 = "sha256-9Rf7GI/qxoqlISD169TJwUVAdJn8TpxTXDNxiQra2UY=";
+  };
+
+  cargoSha256 = "sha256-i1ZIEbU6tw7xA1w+ffD/h1HIkOwVep9wQJys9Bydvv0=";
+
+  cargoBuildFlags = ["--bin" pname];
+
+  nativeBuildInputs = [ protobuf ];
+
+  meta = with lib; {
+    description = "Protobuf plugin for generating Rust code";
+    mainProgram = "protoc-gen-rust";
+    homepage = "https://github.com/stepancheg/rust-protobuf";
+    license = licenses.mit;
+    maintainers = with maintainers; [ lucperkins ];
+  };
+}
diff --git a/pkgs/by-name/re/refinery-cli/package.nix b/pkgs/by-name/re/refinery-cli/package.nix
new file mode 100644
index 000000000000..609a2618f86c
--- /dev/null
+++ b/pkgs/by-name/re/refinery-cli/package.nix
@@ -0,0 +1,28 @@
+{ fetchCrate, lib, stdenv, openssl, pkg-config, rustPlatform, darwin }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "refinery-cli";
+  version = "0.8.14";
+
+  src = fetchCrate {
+    pname = "refinery_cli";
+    inherit version;
+    sha256 = "sha256-gHW+5WWzk1H2O5B2sWdl6QcOeUbNvbdZZBD10SmE1GA=";
+  };
+
+  cargoHash = "sha256-Go7+LZSze/IrNwEl+11Dm5O9RcREyPSkHPjlE9SPO70=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ openssl ]
+    ++ lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.SystemConfiguration ];
+
+  meta = with lib; {
+    description = "Run migrations for the Refinery ORM for Rust via the CLI";
+    mainProgram = "refinery";
+    homepage = "https://github.com/rust-db/refinery";
+    changelog = "https://github.com/rust-db/refinery/blob/${version}/CHANGELOG.md";
+    license = licenses.mit;
+    maintainers = with maintainers; [ lucperkins ];
+  };
+}
diff --git a/pkgs/by-name/tw/twiggy/package.nix b/pkgs/by-name/tw/twiggy/package.nix
new file mode 100644
index 000000000000..25d8ab244d9e
--- /dev/null
+++ b/pkgs/by-name/tw/twiggy/package.nix
@@ -0,0 +1,23 @@
+{ lib
+, fetchCrate
+, rustPlatform }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "twiggy";
+  version = "0.7.0";
+
+  src = fetchCrate {
+    inherit pname version;
+    sha256 = "sha256-NbtS7A5Zl8634Q3xyjVzNraNszjt1uIXqmctArfnqkk=";
+  };
+
+  cargoSha256 = "sha256-94pfhVZ0CNMn+lCl5O+wOyE+D6fVXbH4NAPx92nMNbM=";
+
+  meta = with lib; {
+    homepage = "https://rustwasm.github.io/twiggy/";
+    description = "A code size profiler for Wasm";
+    mainProgram = "twiggy";
+    license = with licenses; [ asl20 mit ];
+    maintainers = with maintainers; [ lucperkins ];
+  };
+}
diff --git a/pkgs/by-name/up/upbound/package.nix b/pkgs/by-name/up/upbound/package.nix
new file mode 100644
index 000000000000..92031aa6dddf
--- /dev/null
+++ b/pkgs/by-name/up/upbound/package.nix
@@ -0,0 +1,32 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "upbound";
+  version = "0.28.0";
+
+  src = fetchFromGitHub {
+    owner = pname;
+    repo = "up";
+    rev = "v${version}";
+    sha256 = "sha256-74kmEjJTcFYRgbuH8hFPS+sadVWk7FkFE+MrapQw/lw=";
+  };
+
+  vendorHash = "sha256-hNEM8U+3T4biEqGoN2ClKLSgKlfT/eoUkQQGiTrR2vM=";
+
+  subPackages = [ "cmd/docker-credential-up" "cmd/up" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/upbound/up/internal/version.version=v${version}"
+  ];
+
+  meta = with lib; {
+    description =
+      "CLI for interacting with Upbound Cloud, Upbound Enterprise, and Universal Crossplane (UXP)";
+    homepage = "https://upbound.io";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ lucperkins ];
+    mainProgram = "up";
+  };
+}
diff --git a/pkgs/by-name/wa/wapm/package.nix b/pkgs/by-name/wa/wapm/package.nix
new file mode 100644
index 000000000000..658aa93ce758
--- /dev/null
+++ b/pkgs/by-name/wa/wapm/package.nix
@@ -0,0 +1,38 @@
+{ lib
+, fetchFromGitHub
+, perl
+, libiconv
+, openssl
+, rustPlatform
+, stdenv
+, darwin
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "wapm-cli";
+  version = "0.5.9";
+
+  src = fetchFromGitHub {
+    owner = "wasmerio";
+    repo = "wapm-cli";
+    rev = "v${version}";
+    sha256 = "sha256-T7YEe8xg5iwI/npisW0m+6FLi+eaAQVgYNe6TvMlhAs=";
+  };
+
+  cargoSha256 = "sha256-r4123NJ+nxNOVIg6svWr636xbxOJQ7tp76JoAi2m9p8=";
+
+  nativeBuildInputs = [ perl ];
+
+  buildInputs = [ libiconv openssl ]
+    ++ lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [ Security SystemConfiguration ]);
+
+  doCheck = false;
+
+  meta = with lib; {
+    description = "A package manager for WebAssembly modules";
+    mainProgram = "wapm";
+    homepage = "https://docs.wasmer.io/ecosystem/wapm";
+    license = with licenses; [ mit ];
+    maintainers = [ maintainers.lucperkins ];
+  };
+}
diff --git a/pkgs/by-name/wi/wizer/package.nix b/pkgs/by-name/wi/wizer/package.nix
new file mode 100644
index 000000000000..7a46d673af9c
--- /dev/null
+++ b/pkgs/by-name/wi/wizer/package.nix
@@ -0,0 +1,45 @@
+{ lib
+, stdenv
+, rustPlatform
+, fetchFromGitHub
+, testers
+, wizer
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "wizer";
+  version = "6.0.0";
+
+  # the crate does not contain files which are necessary for the tests
+  # see https://github.com/bytecodealliance/wizer/commit/3a95e27ce42f1fdaef07b52988e4699eaa221e04
+  src = fetchFromGitHub {
+    owner = "bytecodealliance";
+    repo = "wizer";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-JQrZysQJOM4G5EwyBlXXd7NTCCoGkOLDahwH0I1b0TY=";
+  };
+
+  cargoHash = "sha256-qMBsk8dLmneAYx8FJ9QqW0kLKFTn11EvV9VeVJkr5FU=";
+
+  cargoBuildFlags = [ "--bin" pname ];
+
+  buildFeatures = [ "env_logger" "structopt" ];
+
+  # Setting $HOME to a temporary directory is necessary to prevent checks from failing, as
+  # the test suite creates a cache directory at $HOME/Library/Caches/BytecodeAlliance.wasmtime.
+  preCheck = ''
+    export HOME=$(mktemp -d)
+  '';
+
+  passthru.tests = {
+    version = testers.testVersion { package = wizer; };
+  };
+
+  meta = with lib; {
+    description = "The WebAssembly pre-initializer";
+    mainProgram = "wizer";
+    homepage = "https://github.com/bytecodealliance/wizer";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ lucperkins amesgen ];
+  };
+}
diff --git a/pkgs/development/compilers/assemblyscript/default.nix b/pkgs/development/compilers/assemblyscript/default.nix
deleted file mode 100644
index b0fd15d47941..000000000000
--- a/pkgs/development/compilers/assemblyscript/default.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{ lib
-, buildNpmPackage
-, fetchFromGitHub
-}:
-
-buildNpmPackage rec {
-  pname = "assemblyscript";
-  version = "0.27.23";
-
-  src = fetchFromGitHub {
-    owner = "AssemblyScript";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-pKb46AfL5MGKiH1AjyPeHw7ZeLnIiPYmf8b2bOkuRe0=";
-  };
-
-  npmDepsHash = "sha256-io/3T0LE1kupjtMg8rpQlRmIn048X0jqhKKj/W7Ilo0=";
-
-  meta = with lib; {
-    homepage = "https://github.com/AssemblyScript/${pname}";
-    description = "A TypeScript-like language for WebAssembly";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ lucperkins ];
-  };
-}
diff --git a/pkgs/development/tools/dapr/cli/default.nix b/pkgs/development/tools/dapr/cli/default.nix
deleted file mode 100644
index a672b9637e33..000000000000
--- a/pkgs/development/tools/dapr/cli/default.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{ buildGoModule, fetchFromGitHub, installShellFiles, lib }:
-
-buildGoModule rec {
-  pname = "dapr-cli";
-  version = "1.13.0";
-
-  src = fetchFromGitHub {
-    owner = "dapr";
-    repo = "cli";
-    rev = "v${version}";
-    sha256 = "sha256-nR9+6glX0oUJZq32XxyV4aVjfjVlNycZvMNaVHy+Q1s=";
-  };
-
-  vendorHash = "sha256-kFmoNd40YxUXVXk0F1Bf77KS5AM0jjOTwTjM5pYKkv4=";
-
-  proxyVendor = true;
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  subPackages = [ "." ];
-
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
-  ldflags = [
-    "-X main.version=${version}"
-    "-X main.apiVersion=1.0"
-    "-X github.com/dapr/cli/pkg/standalone.gitcommit=${src.rev}"
-    "-X github.com/dapr/cli/pkg/standalone.gitversion=${version}"
-  ];
-
-  postInstall = ''
-    mv $out/bin/cli $out/bin/dapr
-
-    installShellCompletion --cmd dapr \
-      --bash <($out/bin/dapr completion bash) \
-      --zsh <($out/bin/dapr completion zsh)
-  '';
-
-  meta = with lib; {
-    description = "A CLI for managing Dapr, the distributed application runtime";
-    homepage = "https://dapr.io";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ joshvanl lucperkins ];
-    mainProgram = "dapr";
-  };
-}
diff --git a/pkgs/development/tools/eclint/default.nix b/pkgs/development/tools/eclint/default.nix
deleted file mode 100644
index 3f449489743a..000000000000
--- a/pkgs/development/tools/eclint/default.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{ lib
-, buildGoModule
-, fetchFromGitLab
-}:
-
-buildGoModule
-rec {
-  pname = "eclint";
-  version = "0.5.0";
-
-  src = fetchFromGitLab {
-    owner = "greut";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-x0dBiRHaDxKrTCR2RfP2/bpBo6xewu8FX7Bv4ugaUAY=";
-  };
-
-  vendorHash = "sha256-aNQuALDe37lsmTGpClIBOQJlL0NFSAZCgcmTjx0kP+U=";
-
-  ldflags = [ "-X main.version=${version}" ];
-
-  meta = with lib; {
-    homepage = "https://gitlab.com/greut/eclint";
-    description = "EditorConfig linter written in Go";
-    mainProgram = "eclint";
-    license = licenses.mit;
-    maintainers = with maintainers; [ lucperkins ];
-  };
-}
diff --git a/pkgs/development/tools/oh-my-posh/default.nix b/pkgs/development/tools/oh-my-posh/default.nix
deleted file mode 100644
index c2dd4cb8e5c6..000000000000
--- a/pkgs/development/tools/oh-my-posh/default.nix
+++ /dev/null
@@ -1,62 +0,0 @@
-{ lib
-, buildGoModule
-, fetchFromGitHub
-, installShellFiles
-}:
-
-buildGoModule rec {
-  pname = "oh-my-posh";
-  version = "19.24.3";
-
-  src = fetchFromGitHub {
-    owner = "jandedobbeleer";
-    repo = pname;
-    rev = "refs/tags/v${version}";
-    hash = "sha256-sgtMK1ccf1rX5ZdQpTRClxx112eOFV+BWyTIpMlzLVA=";
-  };
-
-  vendorHash = "sha256-iSbQn86b1xZwlyo5nKYI7LEH5AyWCw7MLgD3Q0mtFfk=";
-
-  sourceRoot = "${src.name}/src";
-
-  nativeBuildInputs = [
-    installShellFiles
-  ];
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X github.com/jandedobbeleer/oh-my-posh/src/build.Version=${version}"
-    "-X github.com/jandedobbeleer/oh-my-posh/src/build.Date=1970-01-01T00:00:00Z"
-  ];
-
-  tags = [
-    "netgo"
-    "osusergo"
-    "static_build"
-  ];
-
-  postPatch = ''
-    # these tests requires internet access
-    rm engine/image_test.go engine/migrate_glyphs_test.go
-  '';
-
-  postInstall = ''
-    mv $out/bin/{src,oh-my-posh}
-    mkdir -p $out/share/oh-my-posh
-    cp -r ${src}/themes $out/share/oh-my-posh/
-    installShellCompletion --cmd oh-my-posh \
-      --bash <($out/bin/oh-my-posh completion bash) \
-      --fish <($out/bin/oh-my-posh completion fish) \
-      --zsh <($out/bin/oh-my-posh completion zsh)
-  '';
-
-  meta = with lib; {
-    description = "A prompt theme engine for any shell";
-    mainProgram = "oh-my-posh";
-    homepage = "https://ohmyposh.dev";
-    changelog = "https://github.com/JanDeDobbeleer/oh-my-posh/releases/tag/v${version}";
-    license = licenses.mit;
-    maintainers = with maintainers; [ lucperkins urandom ];
-  };
-}
diff --git a/pkgs/development/tools/protoc-gen-rust/default.nix b/pkgs/development/tools/protoc-gen-rust/default.nix
deleted file mode 100644
index bba32dd81a4e..000000000000
--- a/pkgs/development/tools/protoc-gen-rust/default.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{ fetchCrate
-, lib
-, rustPlatform
-, protobuf
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "protoc-gen-rust";
-  version = "3.2.0";
-
-  src = fetchCrate {
-    inherit version;
-    pname = "protobuf-codegen";
-    sha256 = "sha256-9Rf7GI/qxoqlISD169TJwUVAdJn8TpxTXDNxiQra2UY=";
-  };
-
-  cargoSha256 = "sha256-i1ZIEbU6tw7xA1w+ffD/h1HIkOwVep9wQJys9Bydvv0=";
-
-  cargoBuildFlags = ["--bin" pname];
-
-  nativeBuildInputs = [ protobuf ];
-
-  meta = with lib; {
-    description = "Protobuf plugin for generating Rust code";
-    mainProgram = "protoc-gen-rust";
-    homepage = "https://github.com/stepancheg/rust-protobuf";
-    license = licenses.mit;
-    maintainers = with maintainers; [ lucperkins ];
-  };
-}
diff --git a/pkgs/development/tools/refinery-cli/default.nix b/pkgs/development/tools/refinery-cli/default.nix
deleted file mode 100644
index 609a2618f86c..000000000000
--- a/pkgs/development/tools/refinery-cli/default.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{ fetchCrate, lib, stdenv, openssl, pkg-config, rustPlatform, darwin }:
-
-rustPlatform.buildRustPackage rec {
-  pname = "refinery-cli";
-  version = "0.8.14";
-
-  src = fetchCrate {
-    pname = "refinery_cli";
-    inherit version;
-    sha256 = "sha256-gHW+5WWzk1H2O5B2sWdl6QcOeUbNvbdZZBD10SmE1GA=";
-  };
-
-  cargoHash = "sha256-Go7+LZSze/IrNwEl+11Dm5O9RcREyPSkHPjlE9SPO70=";
-
-  nativeBuildInputs = [ pkg-config ];
-
-  buildInputs = [ openssl ]
-    ++ lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.SystemConfiguration ];
-
-  meta = with lib; {
-    description = "Run migrations for the Refinery ORM for Rust via the CLI";
-    mainProgram = "refinery";
-    homepage = "https://github.com/rust-db/refinery";
-    changelog = "https://github.com/rust-db/refinery/blob/${version}/CHANGELOG.md";
-    license = licenses.mit;
-    maintainers = with maintainers; [ lucperkins ];
-  };
-}
diff --git a/pkgs/development/tools/rust/cargo-profiler/default.nix b/pkgs/development/tools/rust/cargo-profiler/default.nix
deleted file mode 100644
index 595bf6d8d032..000000000000
--- a/pkgs/development/tools/rust/cargo-profiler/default.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{ fetchFromGitHub
-, lib
-, rustPlatform }:
-
-let
-  # Constants
-  pname = "cargo-profiler";
-  owner = "svenstaro";
-
-  # Version-specific variables
-  version = "0.2.0";
-  rev = "0a8ab772fd5c0f1579e4847c5d05aa443ffa2bc8";
-  sha256 = "sha256-ZRAbvSMrPtgaWy9RwlykQ3iiPxHCMh/tS5p67/4XqqA=";
-  cargoSha256 = "sha256-qt3S6ZcLEP9ZQoP5+kSQdmBlxdMgGUqLszdU7JkFNVI=";
-
-  inherit (rustPlatform) buildRustPackage;
-in buildRustPackage rec {
-  inherit pname version;
-
-  src = fetchFromGitHub {
-    inherit owner rev sha256;
-    repo = pname;
-  };
-
-  inherit cargoSha256;
-
-  meta = with lib; {
-    description = "Cargo subcommand for profiling Rust binaries";
-    mainProgram = "cargo-profiler";
-    homepage = "https://github.com/svenstaro/cargo-profiler";
-    license = licenses.mit;
-    maintainers = with maintainers; [ lucperkins ];
-  };
-}
diff --git a/pkgs/development/tools/rust/cargo-wasi/default.nix b/pkgs/development/tools/rust/cargo-wasi/default.nix
deleted file mode 100644
index bead01fed4ed..000000000000
--- a/pkgs/development/tools/rust/cargo-wasi/default.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{ lib
-, rustPlatform
-, fetchCrate
-, pkg-config
-, stdenv
-, openssl
-, Security
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "cargo-wasi";
-  version = "0.1.28";
-
-  src = fetchCrate {
-    inherit version;
-    pname = "cargo-wasi-src";
-    sha256 = "sha256-fmQ23BtcBUPNcgZgvNq85iqdY6WRUhqwAp4aIobqMIw=";
-  };
-
-  cargoHash = "sha256-yXtxznUp2gECq2CvRByiFzbTjYtWvTheDjGoynJWb+o=";
-
-  nativeBuildInputs = [ pkg-config ];
-
-  buildInputs = lib.optionals stdenv.isLinux [ openssl ]
-    ++ lib.optionals stdenv.isDarwin [ Security ];
-
-  # Checks need to be disabled here because the current test suite makes assumptions
-  # about the surrounding environment that aren't Nix friendly. See these lines for specifics:
-  # https://github.com/bytecodealliance/cargo-wasi/blob/0.1.28/tests/tests/support.rs#L13-L18
-  doCheck = false;
-
-  meta = with lib; {
-    description = "A lightweight Cargo subcommand to build code for the wasm32-wasi target";
-    mainProgram = "cargo-wasi";
-    homepage = "https://bytecodealliance.github.io/cargo-wasi";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ lucperkins ];
-  };
-}
diff --git a/pkgs/development/tools/twiggy/default.nix b/pkgs/development/tools/twiggy/default.nix
deleted file mode 100644
index 25d8ab244d9e..000000000000
--- a/pkgs/development/tools/twiggy/default.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{ lib
-, fetchCrate
-, rustPlatform }:
-
-rustPlatform.buildRustPackage rec {
-  pname = "twiggy";
-  version = "0.7.0";
-
-  src = fetchCrate {
-    inherit pname version;
-    sha256 = "sha256-NbtS7A5Zl8634Q3xyjVzNraNszjt1uIXqmctArfnqkk=";
-  };
-
-  cargoSha256 = "sha256-94pfhVZ0CNMn+lCl5O+wOyE+D6fVXbH4NAPx92nMNbM=";
-
-  meta = with lib; {
-    homepage = "https://rustwasm.github.io/twiggy/";
-    description = "A code size profiler for Wasm";
-    mainProgram = "twiggy";
-    license = with licenses; [ asl20 mit ];
-    maintainers = with maintainers; [ lucperkins ];
-  };
-}
diff --git a/pkgs/development/tools/upbound/default.nix b/pkgs/development/tools/upbound/default.nix
deleted file mode 100644
index 92031aa6dddf..000000000000
--- a/pkgs/development/tools/upbound/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{ lib, buildGoModule, fetchFromGitHub }:
-
-buildGoModule rec {
-  pname = "upbound";
-  version = "0.28.0";
-
-  src = fetchFromGitHub {
-    owner = pname;
-    repo = "up";
-    rev = "v${version}";
-    sha256 = "sha256-74kmEjJTcFYRgbuH8hFPS+sadVWk7FkFE+MrapQw/lw=";
-  };
-
-  vendorHash = "sha256-hNEM8U+3T4biEqGoN2ClKLSgKlfT/eoUkQQGiTrR2vM=";
-
-  subPackages = [ "cmd/docker-credential-up" "cmd/up" ];
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X github.com/upbound/up/internal/version.version=v${version}"
-  ];
-
-  meta = with lib; {
-    description =
-      "CLI for interacting with Upbound Cloud, Upbound Enterprise, and Universal Crossplane (UXP)";
-    homepage = "https://upbound.io";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ lucperkins ];
-    mainProgram = "up";
-  };
-}
diff --git a/pkgs/development/tools/wizer/default.nix b/pkgs/development/tools/wizer/default.nix
deleted file mode 100644
index 7a46d673af9c..000000000000
--- a/pkgs/development/tools/wizer/default.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{ lib
-, stdenv
-, rustPlatform
-, fetchFromGitHub
-, testers
-, wizer
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "wizer";
-  version = "6.0.0";
-
-  # the crate does not contain files which are necessary for the tests
-  # see https://github.com/bytecodealliance/wizer/commit/3a95e27ce42f1fdaef07b52988e4699eaa221e04
-  src = fetchFromGitHub {
-    owner = "bytecodealliance";
-    repo = "wizer";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-JQrZysQJOM4G5EwyBlXXd7NTCCoGkOLDahwH0I1b0TY=";
-  };
-
-  cargoHash = "sha256-qMBsk8dLmneAYx8FJ9QqW0kLKFTn11EvV9VeVJkr5FU=";
-
-  cargoBuildFlags = [ "--bin" pname ];
-
-  buildFeatures = [ "env_logger" "structopt" ];
-
-  # Setting $HOME to a temporary directory is necessary to prevent checks from failing, as
-  # the test suite creates a cache directory at $HOME/Library/Caches/BytecodeAlliance.wasmtime.
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
-  passthru.tests = {
-    version = testers.testVersion { package = wizer; };
-  };
-
-  meta = with lib; {
-    description = "The WebAssembly pre-initializer";
-    mainProgram = "wizer";
-    homepage = "https://github.com/bytecodealliance/wizer";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ lucperkins amesgen ];
-  };
-}
diff --git a/pkgs/tools/package-management/wapm/cli/default.nix b/pkgs/tools/package-management/wapm/cli/default.nix
deleted file mode 100644
index bd345ca6940d..000000000000
--- a/pkgs/tools/package-management/wapm/cli/default.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{ lib
-, fetchFromGitHub
-, perl
-, libiconv
-, openssl
-, rustPlatform
-, Security
-, stdenv
-, SystemConfiguration
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "wapm-cli";
-  version = "0.5.9";
-
-  src = fetchFromGitHub {
-    owner = "wasmerio";
-    repo = "wapm-cli";
-    rev = "v${version}";
-    sha256 = "sha256-T7YEe8xg5iwI/npisW0m+6FLi+eaAQVgYNe6TvMlhAs=";
-  };
-
-  cargoSha256 = "sha256-r4123NJ+nxNOVIg6svWr636xbxOJQ7tp76JoAi2m9p8=";
-
-  nativeBuildInputs = [ perl ];
-
-  buildInputs = [ libiconv openssl ]
-    ++ lib.optionals stdenv.isDarwin [ Security SystemConfiguration ];
-
-  doCheck = false;
-
-  meta = with lib; {
-    description = "A package manager for WebAssembly modules";
-    mainProgram = "wapm";
-    homepage = "https://docs.wasmer.io/ecosystem/wapm";
-    license = with licenses; [ mit ];
-    maintainers = [ maintainers.lucperkins ];
-  };
-}
diff --git a/pkgs/tools/security/doppler/default.nix b/pkgs/tools/security/doppler/default.nix
deleted file mode 100644
index cdeb12f08de2..000000000000
--- a/pkgs/tools/security/doppler/default.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{ buildGoModule
-, doppler
-, fetchFromGitHub
-, installShellFiles
-, lib
-, testers
-}:
-
-buildGoModule rec {
-  pname = "doppler";
-  version = "3.68.0";
-
-  src = fetchFromGitHub {
-    owner = "dopplerhq";
-    repo = "cli";
-    rev = version;
-    sha256 = "sha256-IKfLoCFJOGE200Mef660CQNMukEmpgIWo6ngOYvX5Hw=";
-  };
-
-  vendorHash = "sha256-NUHWKPszQH/pvnA+j65+bJ6t+C0FDRRbTviqkYztpE4=";
-
-  ldflags = [
-    "-s -w"
-    "-X github.com/DopplerHQ/cli/pkg/version.ProgramVersion=v${version}"
-  ];
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  postInstall = ''
-    mv $out/bin/cli $out/bin/doppler
-    installShellCompletion --cmd doppler \
-      --bash <($out/bin/doppler completion bash) \
-      --fish <($out/bin/doppler completion fish) \
-      --zsh <($out/bin/doppler completion zsh)
-  '';
-
-  passthru.tests.version = testers.testVersion {
-    package = doppler;
-    version = "v${version}";
-  };
-
-  meta = with lib; {
-    description = "The official CLI for interacting with your Doppler Enclave secrets and configuration";
-    mainProgram = "doppler";
-    homepage = "https://doppler.com";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ lucperkins ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 81ada7efa1a7..cd7277896fa6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -311,8 +311,6 @@ with pkgs;
 
   asn1c = callPackage ../development/compilers/asn1c { };
 
-  assemblyscript = callPackage ../development/compilers/assemblyscript { };
-
   authz0 = callPackage ../tools/security/authz0 { };
 
   auth0-cli = callPackage ../tools/admin/auth0-cli { };
@@ -769,8 +767,6 @@ with pkgs;
 
   protoc-gen-prost-serde = callPackage ../development/tools/protoc-gen-prost-serde { };
 
-  protoc-gen-rust = callPackage ../development/tools/protoc-gen-rust { };
-
   protoc-gen-tonic = callPackage ../development/tools/protoc-gen-tonic { };
 
   protoc-gen-twirp = callPackage ../development/tools/protoc-gen-twirp { };
@@ -4881,8 +4877,6 @@ with pkgs;
 
   dante = callPackage ../servers/dante { };
 
-  dapr-cli = callPackage ../development/tools/dapr/cli { };
-
   dasel = callPackage ../applications/misc/dasel { };
 
   dasher = callPackage ../applications/accessibility/dasher { };
@@ -4957,8 +4951,6 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Security;
   };
 
-  refinery-cli = callPackage ../development/tools/refinery-cli { };
-
   digitemp = callPackage ../tools/misc/digitemp { };
 
   dijo = callPackage ../tools/misc/dijo {
@@ -5025,8 +5017,6 @@ with pkgs;
 
   dolibarr = callPackage ../servers/web-apps/dolibarr { };
 
-  doppler = callPackage ../tools/security/doppler { };
-
   dosage = callPackage ../applications/graphics/dosage { };
 
   dotenv-linter = callPackage ../development/tools/analysis/dotenv-linter {
@@ -5550,8 +5540,6 @@ with pkgs;
 
   hr = callPackage ../applications/misc/hr { };
 
-  humioctl = callPackage ../applications/logging/humioctl { };
-
   huniq = callPackage ../tools/text/huniq { };
 
   hunt = callPackage ../tools/misc/hunt { };
@@ -11329,8 +11317,6 @@ with pkgs;
 
   ogdf = callPackage ../development/libraries/ogdf { };
 
-  oh-my-posh = callPackage ../development/tools/oh-my-posh { };
-
   oh-my-zsh = callPackage ../shells/zsh/oh-my-zsh { };
 
   ola = callPackage ../applications/misc/ola {
@@ -14079,8 +14065,6 @@ with pkgs;
 
   up = callPackage ../tools/misc/up { };
 
-  upbound = callPackage ../development/tools/upbound { };
-
   upterm = callPackage ../tools/misc/upterm { };
 
   upx = callPackage ../tools/compression/upx { };
@@ -16784,7 +16768,6 @@ with pkgs;
 
   cargo-nextest = callPackage ../development/tools/rust/cargo-nextest { };
   cargo-play = callPackage ../development/tools/rust/cargo-play { };
-  cargo-profiler = callPackage ../development/tools/rust/cargo-profiler { };
   cargo-raze = callPackage ../development/tools/rust/cargo-raze {
     inherit (darwin.apple_sdk.frameworks) Security;
   };
@@ -16822,9 +16805,6 @@ with pkgs;
   cargo-vet = callPackage ../development/tools/rust/cargo-vet {
     inherit (darwin.apple_sdk.frameworks) Security;
   };
-  cargo-wasi = callPackage ../development/tools/rust/cargo-wasi {
-    inherit (darwin.apple_sdk.frameworks) Security;
-  };
   cargo-watch = callPackage ../development/tools/rust/cargo-watch {
     inherit (darwin.apple_sdk.frameworks) Foundation Cocoa;
   };
@@ -17759,10 +17739,6 @@ with pkgs;
 
   waagent = callPackage ../applications/networking/cluster/waagent { };
 
-  wapm-cli = callPackage ../tools/package-management/wapm/cli {
-    inherit (darwin.apple_sdk.frameworks) Security SystemConfiguration;
-  };
-
   wasm = ocamlPackages.wasm;
 
   wasm3 = callPackage ../development/interpreters/wasm3 { };
@@ -18683,8 +18659,6 @@ with pkgs;
 
   easypdkprog = callPackage ../development/embedded/easypdkprog { };
 
-  eclint = callPackage ../development/tools/eclint { };
-
   editorconfig-checker = callPackage ../development/tools/misc/editorconfig-checker { };
 
   editorconfig-core-c = callPackage ../development/tools/misc/editorconfig-core-c { };
@@ -40372,8 +40346,6 @@ with pkgs;
 
   twitch-cli = callPackage ../development/tools/twitch-cli { };
 
-  twiggy = callPackage ../development/tools/twiggy { };
-
   uacme = callPackage ../tools/admin/uacme { };
 
   ufiformat = callPackage ../tools/system/ufiformat { };
@@ -40542,8 +40514,6 @@ with pkgs;
 
   with-shell = callPackage ../applications/misc/with-shell { };
 
-  wizer = darwin.apple_sdk_11_0.callPackage ../development/tools/wizer { };
-
   wmutils-core = callPackage ../tools/X11/wmutils-core { };
 
   wmutils-libwm = callPackage ../tools/X11/wmutils-libwm { };
