From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crates-io-cli: init at 4.0.2
Date: Tue, 16 Jul 2024 10:02:00 +0000
Message-ID: <327613.patch.c58f4c176772@nixpkgs.nixlore.dev>
In-Reply-To: <327613@nixpkgs.nixlore.dev>
References: <327613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327613/commits/c58f4c1767720145d86fc5d85b5a4af40ad087c7
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crates-io-cli/package.nix | 44 +++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/cr/crates-io-cli/package.nix

diff --git a/pkgs/by-name/cr/crates-io-cli/package.nix b/pkgs/by-name/cr/crates-io-cli/package.nix
new file mode 100644
index 000000000000..427eddd7f449
--- /dev/null
+++ b/pkgs/by-name/cr/crates-io-cli/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  openssl,
+  curl,
+  stdenv,
+  darwin,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "crates-io-cli";
+  version = "4.0.2";
+
+  src = fetchFromGitHub {
+    owner = "Byron";
+    repo = "crates-io-cli";
+    rev = "v${version}";
+    hash = "sha256-28tIN8iopTQzT1RooMiB4UUxk6bHbD9V7t/yecEkLpM=";
+  };
+
+  cargoHash = "sha256-d2UKGI5CCN76KNAulGkkpw6aZTnEkCbEc1T3uPDmxC0=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs =
+    [ openssl ]
+    ++ lib.optionals stdenv.isDarwin [
+      curl
+      darwin.apple_sdk.frameworks.Security
+      darwin.apple_sdk.frameworks.SystemConfiguration
+    ];
+
+  doCheck = false; # no checks
+
+  meta = {
+    description = "Command-line interface to interact with crates.io";
+    homepage = "https://github.com/Byron/crates-io-cli";
+    license = lib.licenses.mit;
+    mainProgram = "crates";
+    maintainers = with lib.maintainers; [ aleksana ];
+  };
+}
