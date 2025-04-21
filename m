From: "arthsmn" <arthsmn@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] dfl-login1: init at 0.3.0
Date: Mon, 21 Apr 2025 20:21:34 +0000
Message-ID: <400619.patch.e5a3da0ee746@nixpkgs.nixlore.dev>
In-Reply-To: <400619@nixpkgs.nixlore.dev>
References: <400619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400619/commits/e5a3da0ee7461c81f0c4b2259eff5f492b037332
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/df/dfl-login1/package.nix | 49 ++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/df/dfl-login1/package.nix

diff --git a/pkgs/by-name/df/dfl-login1/package.nix b/pkgs/by-name/df/dfl-login1/package.nix
new file mode 100644
index 000000000000..59984c4d167b
--- /dev/null
+++ b/pkgs/by-name/df/dfl-login1/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  meson,
+  ninja,
+  pkg-config,
+  qt6,
+  systemd,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "dfl-login1";
+  version = "0.3.0";
+
+  src = fetchFromGitLab {
+    owner = "desktop-frameworks";
+    repo = "login1";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-Aw2yg5KH618/lG+BQU8JZhQ/8qr6L3vWiEgUNu7aGYY=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    qt6.qtbase
+    systemd
+  ];
+
+  dontWrapQtApps = true;
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  meta = {
+    description = "Implementation of systemd/elogind for DFL";
+    homepage = "https://gitlab.com/desktop-frameworks/login1";
+    changelog = "https://gitlab.com/desktop-frameworks/login1/-/blob/${finalAttrs.src.rev}/ChangeLog";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ arthsmn ];
+    platforms = lib.platforms.linux;
+  };
+})
