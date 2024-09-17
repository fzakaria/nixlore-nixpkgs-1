From: "Rishi Desai" <rishi@saronic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] moq-relay: init at v0.6.2
Date: Tue, 17 Sep 2024 03:59:11 +0000
Message-ID: <342442.patch.cbcfefb2fe2f@nixpkgs.nixlore.dev>
In-Reply-To: <342442@nixpkgs.nixlore.dev>
References: <342442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342442/commits/cbcfefb2fe2f1f1244162b7e2999510e1a7e6eb9
X-GitHub-Login: therishidesai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/moq-relay/package.nix | 35 +++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/mo/moq-relay/package.nix

diff --git a/pkgs/by-name/mo/moq-relay/package.nix b/pkgs/by-name/mo/moq-relay/package.nix
new file mode 100644
index 000000000000..c065b6ea2301
--- /dev/null
+++ b/pkgs/by-name/mo/moq-relay/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  libressl,
+  pkg-config,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "moq-relay";
+  version = "0.6.2";
+
+  src = fetchFromGitHub {
+    owner = "kixelated";
+    repo = "moq-rs";
+    rev = "moq-relay-v${version}";
+    hash = "sha256-/2+2785FGXErG0uNVuReaf/GCFv2gypMOnrAXrA4qvs=";
+  };
+
+  cargoHash = "sha256-ih1UXbTHQA3wjkmajT1rHN1BUlOE/nkD+EUay1R3twE=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ libressl ];
+
+  meta = {
+    description = "Media Over QUIC relay server";
+    mainProgram = "moq-relay";
+    homepage = "https://quic.video/";
+    license = lib.licenses.asl20;
+    changelog = "https://github.com/kixelated/moq-rs/releases/tag/moq-relay-v${version}";
+    maintainers = [ lib.maintainers.therishidesai ];
+  };
+}
