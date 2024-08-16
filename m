From: "HaskellHegemonie" <znerol@mail.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bato: init at 0.1.7
Date: Fri, 16 Aug 2024 21:54:20 +0000
Message-ID: <335246.patch.c39e28cef834@nixpkgs.nixlore.dev>
In-Reply-To: <335246@nixpkgs.nixlore.dev>
References: <335246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335246/commits/c39e28cef834012009f54ca200061c382fdb3ad2
X-GitHub-Login: HaskellHegemonie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: HaskellHegemonie <znerol@mail.de>
---
 pkgs/by-name/ba/bato/package.nix | 39 ++++++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/ba/bato/package.nix

diff --git a/pkgs/by-name/ba/bato/package.nix b/pkgs/by-name/ba/bato/package.nix
new file mode 100644
index 000000000000..fd3a2ad5851d
--- /dev/null
+++ b/pkgs/by-name/ba/bato/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  pkg-config,
+  cmake,
+  libnotify,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "bato";
+  version = "0.1.7";
+
+  src = fetchFromGitHub {
+    owner = "doums";
+    repo = "bato";
+    rev = "v${version}";
+    hash = "sha256-i2gw8vXiKutq26ACzkVXH3kED7jAngSv2mNo9P3qXnA=";
+  };
+
+  cargoHash = "sha256-cqrSyZjfBSfF015nwOcRy2rkE4XzFPxJCQZGrqZXLEA=";
+
+  nativeBuildInputs = [
+    pkg-config
+    cmake
+  ];
+
+  buildInputs = [ libnotify ];
+
+  meta = {
+    description = "Small program to send battery notifications";
+    homepage = "https://github.com/doums/bato";
+    changelog = "https://github.com/doums/bato/releases/tag/v${version}";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ HaskellHegemonie ];
+    platforms = lib.platforms.linux;
+    mainProgram = "bato";
+  };
+}
