From: "Lucas Chaim" <lpchaim@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] smartcat: init at 1.3.0
Date: Tue, 18 Jun 2024 16:16:00 +0000
Message-ID: <320821.patch.97151c421304@nixpkgs.nixlore.dev>
In-Reply-To: <320821@nixpkgs.nixlore.dev>
References: <320821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320821/commits/97151c421304ad96e18e14907deb5cdd2e1c845d
X-GitHub-Login: lpchaim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds smartcat, a cat-like tool to interact with large language models on
the command line.
I've been looking for a minimal tool to easily work with a locally
running ollama instance, and this was a great fit so I figured I'd try my
hand at adding it to nixpkgs and maintaining it.

Co-authored-by: éclairevoyant <848000+eclairevoyant@users.noreply.github.com>
---
 pkgs/by-name/sm/smartcat/package.nix | 48 ++++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/sm/smartcat/package.nix

diff --git a/pkgs/by-name/sm/smartcat/package.nix b/pkgs/by-name/sm/smartcat/package.nix
new file mode 100644
index 000000000000..f2aad9c58922
--- /dev/null
+++ b/pkgs/by-name/sm/smartcat/package.nix
@@ -0,0 +1,48 @@
+{ lib
+, fetchFromGitHub
+, rustPlatform
+
+, darwin
+, libX11
+, openssl
+, pkg-config
+, stdenv
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "smartcat";
+  version = "1.3.0";
+
+  src = fetchFromGitHub {
+    owner = "efugier";
+    repo = "smartcat";
+    rev = "refs/tags/${version}";
+    hash = "sha256-iCtNNKXo0peGGUaQXKaaYaEo7MAL70PX0BAWPERNmlo=";
+  };
+
+  cargoHash = "sha256-qNl2bI5VqpMfoFc+gZC4XHrNT9pnWseduYSOi5Dzr9M=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    openssl
+    libX11
+  ]
+  ++ lib.optionals stdenv.isDarwin [
+    darwin.apple_sdk.frameworks.AppKit
+    darwin.apple_sdk.frameworks.Security
+    darwin.apple_sdk.frameworks.SystemConfiguration
+  ];
+
+  meta = {
+    description = "Integrate large language models into the command line";
+    homepage = "https://github.com/efugier/smartcat";
+    changelog = "https://github.com/efugier/smartcat/releases/tag/v${version}";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.unix;
+    mainProgram = "sc";
+    maintainers = with lib.maintainers; [ lpchaim ];
+  };
+}
