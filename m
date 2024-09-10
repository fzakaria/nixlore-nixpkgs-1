From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] weaver: init at 0.9.2
Date: Tue, 10 Sep 2024 03:19:08 +0000
Message-ID: <340922.patch.e3f5b04c90a3@nixpkgs.nixlore.dev>
In-Reply-To: <340922@nixpkgs.nixlore.dev>
References: <340922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340922/commits/e3f5b04c90a396e2e80dcb752a94cbbf36de1710
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/weaver/package.nix | 44 ++++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/we/weaver/package.nix

diff --git a/pkgs/by-name/we/weaver/package.nix b/pkgs/by-name/we/weaver/package.nix
new file mode 100644
index 000000000000..d89c5483756a
--- /dev/null
+++ b/pkgs/by-name/we/weaver/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  darwin,
+  testers,
+  weaver,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "weaver";
+  version = "0.9.2";
+
+  src = fetchFromGitHub {
+    owner = "open-telemetry";
+    repo = "weaver";
+    rev = "v${version}";
+    hash = "sha256-HKVUi/XJsvgj+UnhJRa2PkGlfJHNdz8M/re9vYMu1LM=";
+  };
+
+  cargoHash = "sha256-p6NQm4Paq1nDMxmaf3BcZF3V7k6Ifw93BC0InKUjgBk=";
+
+  buildInputs = lib.optionals stdenv.isDarwin (
+    with darwin.apple_sdk_11_0.frameworks; [ SystemConfiguration ]
+  );
+
+  checkFlags = [
+    # Skip tests requiring network
+    "--skip=test_cli_interface"
+  ];
+
+  passthru.tests.version = testers.testVersion {
+    package = weaver;
+  };
+
+  meta = {
+    description = "OpenTelemetry tool for dealing with semantic conventions and application telemetry schemas";
+    homepage = "https://github.com/open-telemetry/weaver";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ aaronjheng ];
+    mainProgram = "weaver";
+  };
+}
