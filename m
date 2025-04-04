From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gritql: init at 0.1.0-alpha.1743007075
Date: Fri, 04 Apr 2025 17:09:53 +0000
Message-ID: <396075.patch.023b4104c6fc@nixpkgs.nixlore.dev>
In-Reply-To: <396075@nixpkgs.nixlore.dev>
References: <396075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396075/commits/023b4104c6fc5cf92d3fbd1635d64da5abfcc9be
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/gritql/grit-tracing.patch | 16 ++++++
 pkgs/by-name/gr/gritql/package.nix        | 65 +++++++++++++++++++++++
 2 files changed, 81 insertions(+)
 create mode 100644 pkgs/by-name/gr/gritql/grit-tracing.patch
 create mode 100644 pkgs/by-name/gr/gritql/package.nix

diff --git a/pkgs/by-name/gr/gritql/grit-tracing.patch b/pkgs/by-name/gr/gritql/grit-tracing.patch
new file mode 100644
index 000000000000..984b38df8fe2
--- /dev/null
+++ b/pkgs/by-name/gr/gritql/grit-tracing.patch
@@ -0,0 +1,16 @@
+diff --git a/crates/cli_bin/Cargo.toml b/crates/cli_bin/Cargo.toml
+index 3c11e317..e4473f8e 100644
+--- a/crates/cli_bin/Cargo.toml
++++ b/crates/cli_bin/Cargo.toml
+@@ -29,9 +29,8 @@ opentelemetry = { version = "0.21.0", optional = true }
+ opentelemetry_sdk = { version = "0.21.1", optional = true, features = [
+   "rt-tokio",
+ ] }
+-tracing-opentelemetry = { version = "0.22.0", optional = true, default-features = false }
+-tracing-subscriber = { version = "0.3", default-features = false, optional = true }
+-
++tracing-opentelemetry = { version = "0.22.0", optional = true, default-features = true }
++tracing-subscriber = { version = "0.3", optional = true, default-features = true }
+ 
+ [dev-dependencies]
+ serde_json = "1.0.96"
diff --git a/pkgs/by-name/gr/gritql/package.nix b/pkgs/by-name/gr/gritql/package.nix
new file mode 100644
index 000000000000..a30cd702d0f4
--- /dev/null
+++ b/pkgs/by-name/gr/gritql/package.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  libgit2,
+  openssl,
+  zlib,
+  zstd,
+  stdenv,
+  darwin,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "gritql";
+  version = "0.1.0-alpha.1743007075";
+
+  src = fetchFromGitHub {
+    owner = "getgrit";
+    repo = "gritql";
+    rev = "v${version}";
+    hash = "sha256-ru8XnXiwwrlrGFtj8kIXUGBS6jnazLIQklZotTPItSw=";
+    fetchSubmodules = true;
+  };
+
+  patches = [
+    # cargo.toml lists two dependencies with required=false and default-features=false -- an illegal combination
+    ./grit-tracing.patch
+  ];
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-tvwxoqPpVoR7oZJuVfssrwica2dVVs2DyvD9mzW+NwU=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs =
+    [
+      libgit2
+      openssl
+      zlib
+      zstd
+    ]
+    ++ lib.optionals stdenv.isDarwin [
+      darwin.apple_sdk.frameworks.CoreFoundation
+      darwin.apple_sdk.frameworks.CoreServices
+      darwin.apple_sdk.frameworks.Security
+      darwin.apple_sdk.frameworks.SystemConfiguration
+    ];
+
+  env = {
+    OPENSSL_NO_VENDOR = true;
+    ZSTD_SYS_USE_PKG_CONFIG = true;
+  };
+
+  meta = {
+    description = "Query language for searching, linting, and modifying code";
+    homepage = "https://github.com/getgrit/gritql";
+    changelog = "https://github.com/getgrit/gritql/releases/tag/v0${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ sarahec ];
+    mainProgram = "grit";
+  };
+}
