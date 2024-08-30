From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dynisland: init at 0.1.3
Date: Fri, 30 Aug 2024 06:41:24 +0000
Message-ID: <338335.patch.91173a41da35@nixpkgs.nixlore.dev>
In-Reply-To: <338335@nixpkgs.nixlore.dev>
References: <338335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338335/commits/91173a41da357a904977374e32ce2e9d7857b0ac
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dy/dynisland/package.nix | 63 +++++++++++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 pkgs/by-name/dy/dynisland/package.nix

diff --git a/pkgs/by-name/dy/dynisland/package.nix b/pkgs/by-name/dy/dynisland/package.nix
new file mode 100644
index 000000000000..9c78c061352a
--- /dev/null
+++ b/pkgs/by-name/dy/dynisland/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  dbus,
+  openssl,
+  gtk4,
+  gtk4-layer-shell,
+  glib,
+  pkg-config,
+  wrapGAppsHook4,
+  installShellFiles,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "dynisland";
+  version = "0.1.3";
+
+  src = fetchFromGitHub {
+    owner = "cr3eperall";
+    repo = "dynisland";
+    rev = "refs/tags/${version}";
+    hash = "sha256-HqwykR6BXxtYSxNUYdegmjCwSVTW29pqP7qLWbcqLeg=";
+    fetchSubmodules = true;
+  };
+
+  cargoHash = "sha256-p67h67fRNcfiQyhCUY5Y11xTTqQbl0Ngx1EhYfaSJmw=";
+
+  buildFeatures = [ "completions" ];
+
+  buildInputs = [
+    dbus
+    openssl
+    gtk4
+    gtk4-layer-shell
+  ];
+
+  nativeBuildInputs = [
+    glib
+    rustPlatform.bindgenHook
+    rustPlatform.cargoSetupHook
+    pkg-config
+    wrapGAppsHook4
+    installShellFiles
+  ];
+
+  postInstall = ''
+    installShellCompletion --cmd dynisland \
+      --bash ./target/dynisland.bash \
+      --fish ./target/dynisland.fish \
+      --zsh ./target/_dynisland
+  '';
+
+  meta = {
+    description = "Dynamic and extensible GTK4 layer-shell, written in Rust";
+    homepage = "https://github.com/cr3eperall/dynisland";
+    changelog = "https://github.com/cr3eperall/dynisland/releases/tag/${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ryand56 ];
+    mainProgram = "dynisland";
+    platforms = lib.platforms.linux;
+  };
+}
