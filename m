From: "arthsmn" <arthsmn@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] dfl-applications: init at 0.3.0
Date: Mon, 21 Apr 2025 20:21:33 +0000
Message-ID: <400619.patch.b1ed2993a72e@nixpkgs.nixlore.dev>
In-Reply-To: <400619@nixpkgs.nixlore.dev>
References: <400619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400619/commits/b1ed2993a72e3a6c61d06d1c2749945350ab9754
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/df/dfl-applications/package.nix | 49 ++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/df/dfl-applications/package.nix

diff --git a/pkgs/by-name/df/dfl-applications/package.nix b/pkgs/by-name/df/dfl-applications/package.nix
new file mode 100644
index 000000000000..82a1ab286ee1
--- /dev/null
+++ b/pkgs/by-name/df/dfl-applications/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  meson,
+  ninja,
+  pkg-config,
+  qt6,
+  dfl-ipc,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "dfl-applications";
+  version = "0.3.0";
+
+  src = fetchFromGitLab {
+    owner = "desktop-frameworks";
+    repo = "applications";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-VDkJkrkhjWi61YD7qNQSF9/ctXtvVf+nh/zUVxAAE4Q=";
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
+    dfl-ipc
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
+    description = "Library provides a thin wrapper around QApplication, QGuiApplication and QCoreApplication";
+    homepage = "https://gitlab.com/desktop-frameworks/applications";
+    changelog = "https://gitlab.com/desktop-frameworks/applications/-/blob/${finalAttrs.src.rev}/ChangeLog";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ arthsmn ];
+    platforms = lib.platforms.linux;
+  };
+})
