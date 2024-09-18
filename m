From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: move to by-name & format with nixfmt
Date: Wed, 18 Sep 2024 02:18:50 +0000
Message-ID: <342694.patch.f680d6bd525f@nixpkgs.nixlore.dev>
In-Reply-To: <342694@nixpkgs.nixlore.dev>
References: <342694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342694/commits/f680d6bd525fb4a57dd16cfddcd6c9d0ce3ee9f1
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amqpcat/package.nix           | 40 +++++++++++
 pkgs/by-name/am/amqpcat/shards.nix            | 12 ++++
 pkgs/by-name/bi/bingo/package.nix             | 38 ++++++++++
 pkgs/by-name/ds/dsp/package.nix               | 54 ++++++++++++++
 pkgs/by-name/go/go-jsonnet/package.nix        | 39 ++++++++++
 pkgs/by-name/go/gojq/package.nix              | 39 ++++++++++
 pkgs/by-name/pb/pb/package.nix                | 43 +++++++++++
 pkgs/by-name/pr/protoscope/package.nix        | 32 +++++++++
 pkgs/by-name/sk/skeema/package.nix            | 71 +++++++++++++++++++
 .../compilers/go-jsonnet/default.nix          | 30 --------
 pkgs/development/tools/amqpcat/default.nix    | 33 ---------
 pkgs/development/tools/amqpcat/shards.nix     | 12 ----
 pkgs/development/tools/bingo/default.nix      | 31 --------
 pkgs/development/tools/gojq/default.nix       | 30 --------
 pkgs/development/tools/protoscope/default.nix | 25 -------
 pkgs/tools/audio/dsp/default.nix              | 53 --------------
 pkgs/tools/misc/pb/default.nix                | 37 ----------
 pkgs/tools/system/skeema/default.nix          | 61 ----------------
 pkgs/top-level/all-packages.nix               | 16 -----
 19 files changed, 368 insertions(+), 328 deletions(-)
 create mode 100644 pkgs/by-name/am/amqpcat/package.nix
 create mode 100644 pkgs/by-name/am/amqpcat/shards.nix
 create mode 100644 pkgs/by-name/bi/bingo/package.nix
 create mode 100644 pkgs/by-name/ds/dsp/package.nix
 create mode 100644 pkgs/by-name/go/go-jsonnet/package.nix
 create mode 100644 pkgs/by-name/go/gojq/package.nix
 create mode 100644 pkgs/by-name/pb/pb/package.nix
 create mode 100644 pkgs/by-name/pr/protoscope/package.nix
 create mode 100644 pkgs/by-name/sk/skeema/package.nix
 delete mode 100644 pkgs/development/compilers/go-jsonnet/default.nix
 delete mode 100644 pkgs/development/tools/amqpcat/default.nix
 delete mode 100644 pkgs/development/tools/amqpcat/shards.nix
 delete mode 100644 pkgs/development/tools/bingo/default.nix
 delete mode 100644 pkgs/development/tools/gojq/default.nix
 delete mode 100644 pkgs/development/tools/protoscope/default.nix
 delete mode 100644 pkgs/tools/audio/dsp/default.nix
 delete mode 100644 pkgs/tools/misc/pb/default.nix
 delete mode 100644 pkgs/tools/system/skeema/default.nix

diff --git a/pkgs/by-name/am/amqpcat/package.nix b/pkgs/by-name/am/amqpcat/package.nix
new file mode 100644
index 000000000000..01c6237acbba
--- /dev/null
+++ b/pkgs/by-name/am/amqpcat/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  fetchFromGitHub,
+  crystal,
+  openssl,
+  testers,
+  amqpcat,
+}:
+
+crystal.buildCrystalPackage rec {
+  pname = "amqpcat";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "cloudamqp";
+    repo = "amqpcat";
+    rev = "v${version}";
+    hash = "sha256-QLVFAcymj7dERbUiRcseiDuuKgrQ8n4LbkdhUyXPcWw=";
+  };
+
+  format = "shards";
+  shardsFile = ./shards.nix;
+
+  buildInputs = [ openssl ];
+
+  # Tests require network access
+  doCheck = false;
+
+  passthru.tests.version = testers.testVersion {
+    package = amqpcat;
+  };
+
+  meta = with lib; {
+    description = "CLI tool for publishing to and consuming from AMQP servers";
+    mainProgram = "amqpcat";
+    homepage = "https://github.com/cloudamqp/amqpcat";
+    license = licenses.mit;
+    maintainers = with maintainers; [ aaronjheng ];
+  };
+}
diff --git a/pkgs/by-name/am/amqpcat/shards.nix b/pkgs/by-name/am/amqpcat/shards.nix
new file mode 100644
index 000000000000..077c49286971
--- /dev/null
+++ b/pkgs/by-name/am/amqpcat/shards.nix
@@ -0,0 +1,12 @@
+{
+  amq-protocol = {
+    url = "https://github.com/cloudamqp/amq-protocol.cr.git";
+    rev = "v1.1.14";
+    sha256 = "1pr5h3lxfhjmarfqpvfldn8d6425g3i56k4p4szk2jkffa0z38nz";
+  };
+  amqp-client = {
+    url = "https://github.com/cloudamqp/amqp-client.cr.git";
+    rev = "v1.2.3";
+    sha256 = "1pbiq5srni87hd8q2x3vs4s2hpajlzzlwgalgnmb35dcyih1ff9k";
+  };
+}
diff --git a/pkgs/by-name/bi/bingo/package.nix b/pkgs/by-name/bi/bingo/package.nix
new file mode 100644
index 000000000000..b1b2d3a91439
--- /dev/null
+++ b/pkgs/by-name/bi/bingo/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "bingo";
+  version = "0.9.0";
+
+  src = fetchFromGitHub {
+    owner = "bwplotka";
+    repo = "bingo";
+    rev = "v${version}";
+    hash = "sha256-bzh6P+J8EoewjOofwWXMgtSXAhESetD3y9EiqLNOT54=";
+  };
+
+  vendorHash = "sha256-cDeeRkTwuwEKNTqK/6ZEKANrjTIUTeR3o5oClkJQ4AE=";
+
+  postPatch = ''
+    rm get_e2e_test.go get_e2e_utils_test.go
+  '';
+
+  CGO_ENABLED = 0;
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  meta = with lib; {
+    description = "Like `go get` but for Go tools! CI Automating versioning of Go binaries in a nested, isolated Go modules";
+    mainProgram = "bingo";
+    homepage = "https://github.com/bwplotka/bingo";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ aaronjheng ];
+  };
+}
diff --git a/pkgs/by-name/ds/dsp/package.nix b/pkgs/by-name/ds/dsp/package.nix
new file mode 100644
index 000000000000..2201fa3d3d30
--- /dev/null
+++ b/pkgs/by-name/ds/dsp/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  fftw,
+  zita-convolver,
+  fftwFloat,
+  libsndfile,
+  ffmpeg,
+  alsa-lib,
+  libao,
+  libmad,
+  ladspaH,
+  libtool,
+  libpulseaudio,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "dsp";
+  version = "1.9";
+
+  src = fetchFromGitHub {
+    owner = "bmc0";
+    repo = "dsp";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-S1pzVQ/ceNsx0vGmzdDWw2TjPVLiRgzR4edFblWsekY=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    fftw
+    zita-convolver
+    fftwFloat
+    libsndfile
+    ffmpeg
+    alsa-lib
+    libao
+    libmad
+    ladspaH
+    libtool
+    libpulseaudio
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/bmc0/dsp";
+    description = "Audio processing program with an interactive mode";
+    license = licenses.isc;
+    maintainers = with maintainers; [ aaronjheng ];
+    platforms = platforms.linux;
+    mainProgram = "dsp";
+  };
+})
diff --git a/pkgs/by-name/go/go-jsonnet/package.nix b/pkgs/by-name/go/go-jsonnet/package.nix
new file mode 100644
index 000000000000..8e531e01a1d2
--- /dev/null
+++ b/pkgs/by-name/go/go-jsonnet/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  testers,
+  go-jsonnet,
+}:
+
+buildGoModule rec {
+  pname = "go-jsonnet";
+  version = "0.20.0";
+
+  src = fetchFromGitHub {
+    owner = "google";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-P69tguBrFF/CSCOfHjCfBT5710oJdhZDh3kMCbc32eE=";
+  };
+
+  vendorHash = "sha256-j1fTOUpLx34TgzW94A/BctLrg9XoTtb3cBizhVJoEEI=";
+
+  subPackages = [ "cmd/jsonnet*" ];
+
+  passthru.tests.version = testers.testVersion {
+    package = go-jsonnet;
+    version = "v${version}";
+  };
+
+  meta = with lib; {
+    description = "Implementation of Jsonnet in pure Go";
+    homepage = "https://github.com/google/go-jsonnet";
+    license = licenses.asl20;
+    maintainers = with maintainers; [
+      nshalman
+      aaronjheng
+    ];
+    mainProgram = "jsonnet";
+  };
+}
diff --git a/pkgs/by-name/go/gojq/package.nix b/pkgs/by-name/go/gojq/package.nix
new file mode 100644
index 000000000000..85e1e63b924d
--- /dev/null
+++ b/pkgs/by-name/go/gojq/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  testers,
+  gojq,
+}:
+
+buildGoModule rec {
+  pname = "gojq";
+  version = "0.12.16";
+
+  src = fetchFromGitHub {
+    owner = "itchyny";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-lCNh0J0vVvSJaNE9fu3X83YRZlWHOI4rQwmrGJDQWzk=";
+  };
+
+  vendorHash = "sha256-ZC0byawZLBwId5GcAgHXRdEOMUSAv4wDNHFHLrbhB+I=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  passthru.tests.version = testers.testVersion {
+    package = gojq;
+  };
+
+  meta = with lib; {
+    description = "Pure Go implementation of jq";
+    homepage = "https://github.com/itchyny/gojq";
+    changelog = "https://github.com/itchyny/gojq/blob/v${version}/CHANGELOG.md";
+    license = licenses.mit;
+    maintainers = with maintainers; [ aaronjheng ];
+    mainProgram = "gojq";
+  };
+}
diff --git a/pkgs/by-name/pb/pb/package.nix b/pkgs/by-name/pb/pb/package.nix
new file mode 100644
index 000000000000..2290e728b450
--- /dev/null
+++ b/pkgs/by-name/pb/pb/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  testers,
+  pb,
+}:
+
+buildGoModule rec {
+  pname = "pb";
+  version = "0.5.2";
+
+  src = fetchFromGitHub {
+    owner = "parseablehq";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-KedO/ngAlabuf3/NPKhutnzLphz6/VxJ+XJvADIP3PQ=";
+  };
+
+  vendorHash = "sha256-RAb2OvN3DF54fsVI5tRtNp1BYwB2qfYome7tj8zxxCY=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.Version=${version}"
+  ];
+
+  tags = [ "kqueue" ];
+
+  passthru.tests.version = testers.testVersion {
+    package = pb;
+    command = "pb version";
+  };
+
+  meta = with lib; {
+    homepage = "https://github.com/parseablehq/pb";
+    changelog = "https://github.com/parseablehq/pb/releases/tag/v${version}";
+    description = "CLI client for Parseable server";
+    license = licenses.agpl3Plus;
+    maintainers = with maintainers; [ aaronjheng ];
+    mainProgram = "pb";
+  };
+}
diff --git a/pkgs/by-name/pr/protoscope/package.nix b/pkgs/by-name/pr/protoscope/package.nix
new file mode 100644
index 000000000000..07a5fdb9ba47
--- /dev/null
+++ b/pkgs/by-name/pr/protoscope/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "protoscope";
+  version = "unstable-2022-11-09";
+
+  src = fetchFromGitHub {
+    owner = "protocolbuffers";
+    repo = "protoscope";
+    rev = "8e7a6aafa2c9958527b1e0747e66e1bfff045819";
+    hash = "sha256-+VIy+CD6bKJzwtpHXRr9MqmsPE2MJ1dRdtvSMUkCh5I=";
+  };
+
+  vendorHash = "sha256-mK8eGo6oembs4nofvROn4g0+oO5E5/zQrmPKMe3xXik=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  meta = with lib; {
+    description = "Simple, human-editable language for representing and emitting the Protobuf wire format";
+    homepage = "https://github.com/protocolbuffers/protoscope";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ aaronjheng ];
+    mainProgram = "protoscope";
+  };
+}
diff --git a/pkgs/by-name/sk/skeema/package.nix b/pkgs/by-name/sk/skeema/package.nix
new file mode 100644
index 000000000000..efbd58d73fbb
--- /dev/null
+++ b/pkgs/by-name/sk/skeema/package.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  coreutils,
+  testers,
+  skeema,
+}:
+
+buildGoModule rec {
+  pname = "skeema";
+  version = "1.12.0";
+
+  src = fetchFromGitHub {
+    owner = "skeema";
+    repo = "skeema";
+    rev = "v${version}";
+    hash = "sha256-MdaMK65PWreIPTuhsm+2ZVRQ8t/wYijkENk8qvX9oEM=";
+  };
+
+  vendorHash = null;
+
+  CGO_ENABLED = 0;
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  preCheck = ''
+    # Fix tests expecting /usr/bin/printf and /bin/echo
+    substituteInPlace skeema_cmd_test.go \
+      --replace /usr/bin/printf "${coreutils}/bin/printf"
+
+    substituteInPlace internal/fs/dir_test.go \
+      --replace /bin/echo "${coreutils}/bin/echo" \
+      --replace /usr/bin/printf "${coreutils}/bin/printf"
+
+    substituteInPlace internal/applier/ddlstatement_test.go \
+      --replace /bin/echo "${coreutils}/bin/echo"
+  '';
+
+  checkFlags =
+    let
+      skippedTests = [
+        # Tests requiring network access to gitlab.com
+        "TestDirRelPath"
+        "TestParseDir"
+
+        # Flaky tests
+        "TestCommandTimeout"
+        "TestShellOutTimeout"
+
+        # Fails with 'internal/fs/testdata/cfgsymlinks1/validrel/.skeema is a symlink pointing outside of its repo'.
+        "TestParseDirSymlinks"
+      ];
+    in
+    [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
+
+  passthru.tests.version = testers.testVersion {
+    package = skeema;
+  };
+
+  meta = with lib; {
+    description = "Declarative pure-SQL schema management for MySQL and MariaDB";
+    homepage = "https://skeema.io/";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ aaronjheng ];
+    mainProgram = "skeema";
+  };
+}
diff --git a/pkgs/development/compilers/go-jsonnet/default.nix b/pkgs/development/compilers/go-jsonnet/default.nix
deleted file mode 100644
index 8f419a189e82..000000000000
--- a/pkgs/development/compilers/go-jsonnet/default.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{ lib, buildGoModule, fetchFromGitHub, testers, go-jsonnet }:
-
-buildGoModule rec {
-  pname = "go-jsonnet";
-  version = "0.20.0";
-
-  src = fetchFromGitHub {
-    owner = "google";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-P69tguBrFF/CSCOfHjCfBT5710oJdhZDh3kMCbc32eE=";
-  };
-
-  vendorHash = "sha256-j1fTOUpLx34TgzW94A/BctLrg9XoTtb3cBizhVJoEEI=";
-
-  subPackages = [ "cmd/jsonnet*" ];
-
-  passthru.tests.version = testers.testVersion {
-    package = go-jsonnet;
-    version = "v${version}";
-  };
-
-  meta = with lib; {
-    description = "Implementation of Jsonnet in pure Go";
-    homepage = "https://github.com/google/go-jsonnet";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ nshalman aaronjheng ];
-    mainProgram = "jsonnet";
-  };
-}
diff --git a/pkgs/development/tools/amqpcat/default.nix b/pkgs/development/tools/amqpcat/default.nix
deleted file mode 100644
index 38c0b5302ff1..000000000000
--- a/pkgs/development/tools/amqpcat/default.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{ lib, fetchFromGitHub, crystal, openssl, testers, amqpcat }:
-
-crystal.buildCrystalPackage rec {
-  pname = "amqpcat";
-  version = "1.0.0";
-
-  src = fetchFromGitHub {
-    owner = "cloudamqp";
-    repo = "amqpcat";
-    rev = "v${version}";
-    hash = "sha256-QLVFAcymj7dERbUiRcseiDuuKgrQ8n4LbkdhUyXPcWw=";
-  };
-
-  format = "shards";
-  shardsFile = ./shards.nix;
-
-  buildInputs = [ openssl ];
-
-  # Tests require network access
-  doCheck = false;
-
-  passthru.tests.version = testers.testVersion {
-    package = amqpcat;
-  };
-
-  meta = with lib; {
-    description = "CLI tool for publishing to and consuming from AMQP servers";
-    mainProgram = "amqpcat";
-    homepage = "https://github.com/cloudamqp/amqpcat";
-    license = licenses.mit;
-    maintainers = with maintainers; [ aaronjheng ];
-  };
-}
diff --git a/pkgs/development/tools/amqpcat/shards.nix b/pkgs/development/tools/amqpcat/shards.nix
deleted file mode 100644
index 077c49286971..000000000000
--- a/pkgs/development/tools/amqpcat/shards.nix
+++ /dev/null
@@ -1,12 +0,0 @@
-{
-  amq-protocol = {
-    url = "https://github.com/cloudamqp/amq-protocol.cr.git";
-    rev = "v1.1.14";
-    sha256 = "1pr5h3lxfhjmarfqpvfldn8d6425g3i56k4p4szk2jkffa0z38nz";
-  };
-  amqp-client = {
-    url = "https://github.com/cloudamqp/amqp-client.cr.git";
-    rev = "v1.2.3";
-    sha256 = "1pbiq5srni87hd8q2x3vs4s2hpajlzzlwgalgnmb35dcyih1ff9k";
-  };
-}
diff --git a/pkgs/development/tools/bingo/default.nix b/pkgs/development/tools/bingo/default.nix
deleted file mode 100644
index 9af3b77dfbff..000000000000
--- a/pkgs/development/tools/bingo/default.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{ lib, buildGoModule, fetchFromGitHub }:
-
-buildGoModule rec {
-  pname = "bingo";
-  version = "0.9.0";
-
-  src = fetchFromGitHub {
-    owner = "bwplotka";
-    repo = "bingo";
-    rev = "v${version}";
-    hash = "sha256-bzh6P+J8EoewjOofwWXMgtSXAhESetD3y9EiqLNOT54=";
-  };
-
-  vendorHash = "sha256-cDeeRkTwuwEKNTqK/6ZEKANrjTIUTeR3o5oClkJQ4AE=";
-
-  postPatch = ''
-    rm get_e2e_test.go get_e2e_utils_test.go
-  '';
-
-  CGO_ENABLED = 0;
-
-  ldflags = [ "-s" "-w" ];
-
-  meta = with lib; {
-    description = "Like `go get` but for Go tools! CI Automating versioning of Go binaries in a nested, isolated Go modules";
-    mainProgram = "bingo";
-    homepage = "https://github.com/bwplotka/bingo";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ aaronjheng ];
-  };
-}
diff --git a/pkgs/development/tools/gojq/default.nix b/pkgs/development/tools/gojq/default.nix
deleted file mode 100644
index 8a573665b4b8..000000000000
--- a/pkgs/development/tools/gojq/default.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{ lib, buildGoModule, fetchFromGitHub, testers, gojq }:
-
-buildGoModule rec {
-  pname = "gojq";
-  version = "0.12.16";
-
-  src = fetchFromGitHub {
-    owner = "itchyny";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-lCNh0J0vVvSJaNE9fu3X83YRZlWHOI4rQwmrGJDQWzk=";
-  };
-
-  vendorHash = "sha256-ZC0byawZLBwId5GcAgHXRdEOMUSAv4wDNHFHLrbhB+I=";
-
-  ldflags = [ "-s" "-w" ];
-
-  passthru.tests.version = testers.testVersion {
-    package = gojq;
-  };
-
-  meta = with lib; {
-    description = "Pure Go implementation of jq";
-    homepage = "https://github.com/itchyny/gojq";
-    changelog = "https://github.com/itchyny/gojq/blob/v${version}/CHANGELOG.md";
-    license = licenses.mit;
-    maintainers = with maintainers; [ aaronjheng ];
-    mainProgram = "gojq";
-  };
-}
diff --git a/pkgs/development/tools/protoscope/default.nix b/pkgs/development/tools/protoscope/default.nix
deleted file mode 100644
index 98ebbc995617..000000000000
--- a/pkgs/development/tools/protoscope/default.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{ lib, buildGoModule, fetchFromGitHub }:
-
-buildGoModule rec {
-  pname = "protoscope";
-  version = "unstable-2022-11-09";
-
-  src = fetchFromGitHub {
-    owner = "protocolbuffers";
-    repo = "protoscope";
-    rev = "8e7a6aafa2c9958527b1e0747e66e1bfff045819";
-    hash = "sha256-+VIy+CD6bKJzwtpHXRr9MqmsPE2MJ1dRdtvSMUkCh5I=";
-  };
-
-  vendorHash = "sha256-mK8eGo6oembs4nofvROn4g0+oO5E5/zQrmPKMe3xXik=";
-
-  ldflags = [ "-s" "-w" ];
-
-  meta = with lib; {
-    description = "Simple, human-editable language for representing and emitting the Protobuf wire format";
-    mainProgram = "protoscope";
-    homepage = "https://github.com/protocolbuffers/protoscope";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ aaronjheng ];
-  };
-}
diff --git a/pkgs/tools/audio/dsp/default.nix b/pkgs/tools/audio/dsp/default.nix
deleted file mode 100644
index f827e281681b..000000000000
--- a/pkgs/tools/audio/dsp/default.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, pkg-config
-, fftw
-, zita-convolver
-, fftwFloat
-, libsndfile
-, ffmpeg
-, alsa-lib
-, libao
-, libmad
-, ladspaH
-, libtool
-, libpulseaudio
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "dsp";
-  version = "1.9";
-
-  src = fetchFromGitHub {
-    owner = "bmc0";
-    repo = "dsp";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-S1pzVQ/ceNsx0vGmzdDWw2TjPVLiRgzR4edFblWsekY=";
-  };
-
-  nativeBuildInputs = [ pkg-config ];
-
-  buildInputs = [
-    fftw
-    zita-convolver
-    fftwFloat
-    libsndfile
-    ffmpeg
-    alsa-lib
-    libao
-    libmad
-    ladspaH
-    libtool
-    libpulseaudio
-  ];
-
-  meta = with lib; {
-    homepage = "https://github.com/bmc0/dsp";
-    description = "Audio processing program with an interactive mode";
-    license = licenses.isc;
-    maintainers = with maintainers; [ aaronjheng ];
-    platforms = platforms.linux;
-    mainProgram = "dsp";
-  };
-})
diff --git a/pkgs/tools/misc/pb/default.nix b/pkgs/tools/misc/pb/default.nix
deleted file mode 100644
index 7e427b1b4e33..000000000000
--- a/pkgs/tools/misc/pb/default.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{ lib, buildGoModule, fetchFromGitHub, testers, pb }:
-
-buildGoModule rec {
-  pname = "pb";
-  version = "0.5.2";
-
-  src = fetchFromGitHub {
-    owner = "parseablehq";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-KedO/ngAlabuf3/NPKhutnzLphz6/VxJ+XJvADIP3PQ=";
-  };
-
-  vendorHash = "sha256-RAb2OvN3DF54fsVI5tRtNp1BYwB2qfYome7tj8zxxCY=";
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X main.Version=${version}"
-  ];
-
-  tags = [ "kqueue" ];
-
-  passthru.tests.version = testers.testVersion {
-    package = pb;
-    command = "pb version";
-  };
-
-  meta = with lib; {
-    homepage = "https://github.com/parseablehq/pb";
-    changelog = "https://github.com/parseablehq/pb/releases/tag/v${version}";
-    description = "CLI client for Parseable server";
-    license = licenses.agpl3Plus;
-    maintainers = with maintainers; [ aaronjheng ];
-    mainProgram = "pb";
-  };
-}
diff --git a/pkgs/tools/system/skeema/default.nix b/pkgs/tools/system/skeema/default.nix
deleted file mode 100644
index a89538b2966b..000000000000
--- a/pkgs/tools/system/skeema/default.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{ lib, buildGoModule, fetchFromGitHub, coreutils, testers, skeema }:
-
-buildGoModule rec {
-  pname = "skeema";
-  version = "1.12.0";
-
-  src = fetchFromGitHub {
-    owner = "skeema";
-    repo = "skeema";
-    rev = "v${version}";
-    hash = "sha256-MdaMK65PWreIPTuhsm+2ZVRQ8t/wYijkENk8qvX9oEM=";
-  };
-
-  vendorHash = null;
-
-  CGO_ENABLED = 0;
-
-  ldflags = [ "-s" "-w" ];
-
-  preCheck = ''
-    # Fix tests expecting /usr/bin/printf and /bin/echo
-    substituteInPlace skeema_cmd_test.go \
-      --replace /usr/bin/printf "${coreutils}/bin/printf"
-
-    substituteInPlace internal/fs/dir_test.go \
-      --replace /bin/echo "${coreutils}/bin/echo" \
-      --replace /usr/bin/printf "${coreutils}/bin/printf"
-
-    substituteInPlace internal/applier/ddlstatement_test.go \
-      --replace /bin/echo "${coreutils}/bin/echo"
-  '';
-
-  checkFlags =
-    let
-      skippedTests = [
-        # Tests requiring network access to gitlab.com
-        "TestDirRelPath"
-        "TestParseDir"
-
-        # Flaky tests
-        "TestCommandTimeout"
-        "TestShellOutTimeout"
-
-        # Fails with 'internal/fs/testdata/cfgsymlinks1/validrel/.skeema is a symlink pointing outside of its repo'.
-        "TestParseDirSymlinks"
-      ];
-    in
-    [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
-
-  passthru.tests.version = testers.testVersion {
-    package = skeema;
-  };
-
-  meta = with lib; {
-    description = "Declarative pure-SQL schema management for MySQL and MariaDB";
-    homepage = "https://skeema.io/";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ aaronjheng ];
-    mainProgram = "skeema";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 34ab7c71648f..0cd7667def38 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -237,8 +237,6 @@ with pkgs;
 
   althttpd = callPackage ../servers/althttpd { };
 
-  amqpcat = callPackage ../development/tools/amqpcat { };
-
   anders = callPackage ../applications/science/logic/anders { };
 
   ariang = callPackage ../servers/ariang { };
@@ -337,8 +335,6 @@ with pkgs;
 
   binbloom = callPackage ../tools/security/binbloom { };
 
-  bingo = callPackage ../development/tools/bingo { };
-
   bin2c = callPackage ../development/tools/bin2c { };
 
   binserve = callPackage ../servers/binserve {
@@ -654,8 +650,6 @@ with pkgs;
 
   gokrazy = callPackage ../development/misc/gokrazy { };
 
-  gojq = callPackage ../development/tools/gojq { };
-
   govulncheck = callPackage ../tools/security/govulncheck { };
 
   gpick = callPackage ../tools/misc/gpick { };
@@ -5976,8 +5970,6 @@ with pkgs;
 
   syscall_limiter = callPackage ../os-specific/linux/syscall_limiter { };
 
-  skeema = callPackage ../tools/system/skeema { };
-
   svt-av1 = callPackage ../tools/video/svt-av1 { };
 
   inherit (callPackages ../servers/rainloop { })
@@ -7006,8 +6998,6 @@ with pkgs;
 
   diffutils = callPackage ../tools/text/diffutils { };
 
-  dsp = callPackage ../tools/audio/dsp { };
-
   dirdiff = callPackage ../tools/text/dirdiff { };
 
   dwdiff = callPackage ../applications/misc/dwdiff { };
@@ -11510,8 +11500,6 @@ with pkgs;
 
   proot = callPackage ../tools/system/proot { };
 
-  protoscope = callPackage ../development/tools/protoscope { };
-
   prototypejs = callPackage ../development/libraries/prototypejs { };
 
   proxmark3 = libsForQt5.callPackage ../tools/security/proxmark3/default.nix {
@@ -20672,8 +20660,6 @@ with pkgs;
 
   jrsonnet = callPackage ../development/compilers/jrsonnet { };
 
-  go-jsonnet = callPackage ../development/compilers/go-jsonnet { };
-
   jsonrpc-glib = callPackage ../development/libraries/jsonrpc-glib { };
 
   jxrlib = callPackage ../development/libraries/jxrlib { };
@@ -32186,8 +32172,6 @@ with pkgs;
 
   metal-cli = callPackage ../development/tools/metal-cli { };
 
-  pb = callPackage ../tools/misc/pb { };
-
   pb_cli = callPackage ../tools/misc/pb_cli { };
 
   capture = callPackage ../tools/misc/capture { };
