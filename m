From: "IogaMaster" <iogamastercode@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] intelli-shell: init at 0.2.7
Date: Sat, 17 Feb 2024 02:22:04 +0000
Message-ID: <289430.patch.22c0b3210b1d@nixpkgs.nixlore.dev>
In-Reply-To: <289430@nixpkgs.nixlore.dev>
References: <289430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289430/commits/22c0b3210b1d5aa9bc92c805f1226eab5e851aa7
X-GitHub-Login: IogaMaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/lasantosr/intelli-shell
Closes #289067
---
 pkgs/by-name/in/intelli-shell/package.nix | 50 +++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/in/intelli-shell/package.nix

diff --git a/pkgs/by-name/in/intelli-shell/package.nix b/pkgs/by-name/in/intelli-shell/package.nix
new file mode 100644
index 000000000000..d3095b9e9b8b
--- /dev/null
+++ b/pkgs/by-name/in/intelli-shell/package.nix
@@ -0,0 +1,50 @@
+{ lib
+, rustPlatform
+, fetchFromGitHub
+, pkg-config
+, libgit2
+, openssl
+, sqlite
+, zlib
+, stdenv
+, darwin
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "intelli-shell";
+  version = "0.2.7";
+
+  src = fetchFromGitHub {
+    owner = "lasantosr";
+    repo = "intelli-shell";
+    rev = "v${version}";
+    hash = "sha256-D7hB1vKi54L7hU3TqTvzxXIr6XohfYLUTidR6wFJmfo=";
+  };
+
+  cargoHash = "sha256-OAQpOxPWg27kIeM37S5SEGFHMwJPvTGREtG9rd6+lDM=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    libgit2
+    openssl
+    sqlite
+    zlib
+  ] ++ lib.optionals stdenv.isDarwin [
+    darwin.apple_sdk.frameworks.Security
+  ];
+
+  env = {
+    OPENSSL_NO_VENDOR = true;
+  };
+
+  meta = with lib; {
+    description = "Like IntelliSense, but for shells";
+    homepage = "https://github.com/lasantosr/intelli-shell";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ iogamaster ];
+    mainProgram = "intelli-shell";
+  };
+}
