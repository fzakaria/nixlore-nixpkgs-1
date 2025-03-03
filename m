From: =?utf-8?q?Pablo_G=C3=B3mez?= <pablogomez@pablogomez.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add nping v0.2.6
Date: Mon, 03 Mar 2025 16:43:16 +0000
Message-ID: <386781.patch.2e1ba6da872b@nixpkgs.nixlore.dev>
In-Reply-To: <386781@nixpkgs.nixlore.dev>
References: <386781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386781/commits/2e1ba6da872bba4201b17fdef4190934a87c6ad9
X-GitHub-Login: pblgomez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Pablo Gómez <pablogomez@pablogomez.com>
---
 pkgs/by-name/np/nping/package.nix | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/np/nping/package.nix

diff --git a/pkgs/by-name/np/nping/package.nix b/pkgs/by-name/np/nping/package.nix
new file mode 100644
index 000000000000..8c9f25d5da61
--- /dev/null
+++ b/pkgs/by-name/np/nping/package.nix
@@ -0,0 +1,29 @@
+{
+  fetchFromGitHub,
+  lib,
+  rustPlatform,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "nping";
+  version = "0.2.6";
+  src = fetchFromGitHub {
+    owner = "hanshuaikang";
+    repo = "Nping";
+    rev = "v${version}";
+    hash = "sha256-PWsTs2uSTWiLUUNoXR9m198O7HNC5PiUlihkzSoGv/8=";
+  };
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-Qvi8DTzApXVzmT3yV5DULdYz05RhV4i0cLKAQ3y1tGo=";
+  meta = with lib; {
+    description = "Nping mean NB Ping, A Ping Tool in Rust with Real-Time Data and Visualizations";
+    longDescription = ''
+      Nping is a Ping tool developed in Rust. It supports concurrent Ping for multiple addresses, visual chart display,
+      real-time data updates, and other features.'';
+    homepage = "https://github.com/hanshuaikang/Nping";
+    changelog = "https://github.com/hanshuaikang/Nping/releases/tag/v${version}";
+    license = licenses.mit;
+    mainProgram = "nping";
+    maintainers = with maintainers; [ pblgomez ];
+    platfotms = platforms.unix;
+  };
+}
