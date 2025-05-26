From: "DashieTM" <fabio.lenherr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprdock: init at 0.4.0
Date: Mon, 26 May 2025 18:31:22 +0000
Message-ID: <411193.patch.e954d4611c53@nixpkgs.nixlore.dev>
In-Reply-To: <411193@nixpkgs.nixlore.dev>
References: <411193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411193/commits/e954d4611c5324a10969f24b71317a49b5e6c172
X-GitHub-Login: DashieTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprdock/package.nix | 52 ++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/hy/hyprdock/package.nix

diff --git a/pkgs/by-name/hy/hyprdock/package.nix b/pkgs/by-name/hy/hyprdock/package.nix
new file mode 100644
index 000000000000..79d8b14cc961
--- /dev/null
+++ b/pkgs/by-name/hy/hyprdock/package.nix
@@ -0,0 +1,52 @@
+{
+  cargo,
+  fetchFromGitHub,
+  gtk-layer-shell,
+  gtk3,
+  hyprdock,
+  lib,
+  nix-update-script,
+  pkg-config,
+  rustPlatform,
+  rustc,
+  testers,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "hyprdock";
+  version = "0.4.3";
+
+  src = fetchFromGitHub {
+    owner = "Xetibo";
+    repo = "hyprdock";
+    tag = "${version}";
+    hash = "sha256-ZGCzz+2++YxGFaFBV2G2j6MglW/B6+rBrvVy9H/OUJw=";
+  };
+
+  cargoHash = "sha256-LEJXqt/Cb6Bp4Gym2v2yIUjqcbTgxVwR8PqaWJE1sx0=";
+
+  buildInputs = [
+    gtk3
+    gtk-layer-shell
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+    cargo
+    rustc
+  ];
+
+  passthru = {
+    tests.version = testers.testVersion { package = hyprdock; };
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Docking program for Hyprland with acpid socket";
+    homepage = "https://github.com/Xetibo/hyprdock";
+    changelog = "https://github.com/Xetibo/hyprdock/releases/tag/${version}";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ dashietm ];
+    mainProgram = "hyprdock";
+    platforms = lib.platforms.linux;
+  };
+}
