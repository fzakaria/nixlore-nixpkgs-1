From: "IogaMaster" <iogamastercode@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] playit: init at 0.15.26
Date: Thu, 07 Mar 2024 18:21:05 +0000
Message-ID: <294103.patch.2dc5b3f3b60d@nixpkgs.nixlore.dev>
In-Reply-To: <294103@nixpkgs.nixlore.dev>
References: <294103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294103/commits/2dc5b3f3b60d4ab51090fac1e2a2934df6b7d7ac
X-GitHub-Login: IogaMaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/playit-cloud/playit-agent

Co-authored-by: Aleksana <alexander.huang.y@gmail.com>
---
 pkgs/by-name/pl/playit/package.nix | 33 ++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/pl/playit/package.nix

diff --git a/pkgs/by-name/pl/playit/package.nix b/pkgs/by-name/pl/playit/package.nix
new file mode 100644
index 000000000000..a8696d7528d6
--- /dev/null
+++ b/pkgs/by-name/pl/playit/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  stdenv,
+  darwin,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "playit";
+  version = "0.15.26";
+
+  src = fetchFromGitHub {
+    owner = "playit-cloud";
+    repo = "playit-agent";
+    rev = "v${version}";
+    hash = "sha256-zmiv007/am9KnxpauelNNrfdJuJSqmDspLKqP6pCjIs=";
+  };
+
+  cargoHash = "sha256-HIwoPmxMvq3zlhzqSNKZVnWUxW9jE6c0lzztmSYpHzM=";
+
+  buildInputs = lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.Security ];
+
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Global proxy to run an online game server";
+    homepage = "https://github.com/playit-cloud/playit-agent";
+    license = licenses.bsd2;
+    maintainers = with maintainers; [ iogamaster ];
+    mainProgram = "playit-cli";
+  };
+}
