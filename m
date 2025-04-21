From: "arthsmn" <arthsmn@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] dftl-ipc: init at 0.3.0
Date: Mon, 21 Apr 2025 20:21:31 +0000
Message-ID: <400619.patch.1ef1ab78c2e0@nixpkgs.nixlore.dev>
In-Reply-To: <400619@nixpkgs.nixlore.dev>
References: <400619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400619/commits/1ef1ab78c2e095c1bfccd74a6df7ee7210e04fad
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/df/dfl-ipc/package.nix | 45 +++++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/df/dfl-ipc/package.nix

diff --git a/pkgs/by-name/df/dfl-ipc/package.nix b/pkgs/by-name/df/dfl-ipc/package.nix
new file mode 100644
index 000000000000..b1e09c6871c5
--- /dev/null
+++ b/pkgs/by-name/df/dfl-ipc/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  meson,
+  ninja,
+  qt6,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "dfl-ipc";
+  version = "0.3.0";
+
+  src = fetchFromGitLab {
+    owner = "desktop-frameworks";
+    repo = "ipc";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-GjQg7Fq7fWal1vh/jR5qqm+qs+D/McCoQfktOvO86eA=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+  ];
+
+  buildInputs = [
+    qt6.qtbase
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
+    description = "A very simple set of IPC classes for inter-process communication";
+    homepage = "https://gitlab.com/desktop-frameworks/ipc";
+    changelog = "https://gitlab.com/desktop-frameworks/ipc/-/blob/${finalAttrs.src.rev}/ChangeLog";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ arthsmn ];
+    platforms = lib.platforms.linux;
+  };
+})
