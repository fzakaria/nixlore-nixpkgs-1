From: "Brian McGillion" <bmg.avoin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mdbook-alerts: init at 0.6.0
Date: Thu, 25 Jul 2024 04:16:41 +0000
Message-ID: <329812.patch.9bca10c7214c@nixpkgs.nixlore.dev>
In-Reply-To: <329812@nixpkgs.nixlore.dev>
References: <329812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329812/commits/9bca10c7214cf10ce8aa8d7be7566c5c713eecec
X-GitHub-Login: brianmcgillion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add mdbook-alerts a pre-processor for mdbook to support the inclusion of
Markdown alerts.

https://github.com/lambdalisue/rs-mdbook-alerts

Signed-off-by: Brian McGillion <bmg.avoin@gmail.com>
---
 pkgs/by-name/md/mdbook-alerts/package.nix | 37 +++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/md/mdbook-alerts/package.nix

diff --git a/pkgs/by-name/md/mdbook-alerts/package.nix b/pkgs/by-name/md/mdbook-alerts/package.nix
new file mode 100644
index 000000000000..1dbca74813ec
--- /dev/null
+++ b/pkgs/by-name/md/mdbook-alerts/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  rustPlatform,
+  darwin,
+  CoreServices ? darwin.apple_sdk.frameworks.CoreServices,
+}:
+let
+  version = "0.6.0";
+in
+rustPlatform.buildRustPackage {
+  pname = "mdbook-alerts";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "lambdalisue";
+    repo = "rs-mdbook-alerts";
+    rev = "v${version}";
+    hash = "sha256-LKNEI4dPXQwa+7JqLXpFZeKaQSSS5DFdeGuxEGNgPCU=";
+  };
+
+  cargoHash = "sha256-oycBTCjC58cO9q+eeO1nFGZGKdp6Bilgs8aFHW/4gXs=";
+
+  buildInputs = lib.optionals stdenv.isDarwin [ CoreServices ];
+
+  meta = {
+    description = "Preprocessor for mdbook to support the inclusion of Markdown alerts";
+    mainProgram = "mdbook-alerts";
+    homepage = "https://github.com/lambdalisue/rs-mdbook-alerts";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      brianmcgillion
+      matthiasbeyer
+    ];
+  };
+}
