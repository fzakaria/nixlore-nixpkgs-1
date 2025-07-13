From: "haruki7049" <tontonkirikiri@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-packager: Init at 0.11.5
Date: Sun, 13 Jul 2025 04:33:06 +0000
Message-ID: <424732.patch.5af682ffd9c4@nixpkgs.nixlore.dev>
In-Reply-To: <424732@nixpkgs.nixlore.dev>
References: <424732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424732/commits/5af682ffd9c4854a4dcf3eb577d60a62958779bd
X-GitHub-Login: haruki7049
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-packager/package.nix | 58 ++++++++++++++++++++++
 1 file changed, 58 insertions(+)
 create mode 100644 pkgs/by-name/ca/cargo-packager/package.nix

diff --git a/pkgs/by-name/ca/cargo-packager/package.nix b/pkgs/by-name/ca/cargo-packager/package.nix
new file mode 100644
index 000000000000..2ffd43b37821
--- /dev/null
+++ b/pkgs/by-name/ca/cargo-packager/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+
+  pkg-config,
+  libsoup_3,
+  glib,
+  gtk3,
+  webkitgtk_4_1,
+  xdotool,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "cargo-packager";
+  version = "0.11.5";
+
+  src = fetchFromGitHub {
+    owner = "crabnebula-dev";
+    repo = "cargo-packager";
+    tag = "cargo-packager-v${finalAttrs.version}";
+    hash = "sha256-qCecd4IoDn+UpRm+0yCFpN7rj68pZD85xGYudjCB+hM=";
+  };
+
+  cargoHash = "sha256-YKnQQ60N4Zxud9ZMqcKpQJ1l5txR8jaxLi5XFY3Buew=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    libsoup_3
+    glib
+    gtk3
+    webkitgtk_4_1
+    xdotool
+  ];
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "cargo-packager-v(.*)"
+    ];
+  };
+
+  meta = {
+    description = "Rust executable packager, bundler and updater";
+    mainProgram = "cargo-packager";
+    homepage = "https://github.com/crabnebula-dev/cargo-packager";
+    changelog = "https://github.com/crabnebula-dev/cargo-packager/releases/tag/cargo-packager-v${finalAttrs.version}";
+    license = with lib.licenses; [
+      mit
+      asl20
+    ];
+    maintainers = with lib.maintainers; [ haruki7049 ];
+  };
+})
