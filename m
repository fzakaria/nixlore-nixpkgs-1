From: "arthsmn" <arthsmn@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] dfl-utils: init at 0.3.0
Date: Mon, 21 Apr 2025 20:21:32 +0000
Message-ID: <400619.patch.c9342e3dacd4@nixpkgs.nixlore.dev>
In-Reply-To: <400619@nixpkgs.nixlore.dev>
References: <400619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400619/commits/c9342e3dacd4fc34cf87b9b1e9bc2a986bba4415
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/df/dfl-utils/package.nix | 45 +++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/df/dfl-utils/package.nix

diff --git a/pkgs/by-name/df/dfl-utils/package.nix b/pkgs/by-name/df/dfl-utils/package.nix
new file mode 100644
index 000000000000..f229cf90f84d
--- /dev/null
+++ b/pkgs/by-name/df/dfl-utils/package.nix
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
+  pname = "dfl-utils";
+  version = "0.3.0";
+
+  src = fetchFromGitLab {
+    owner = "desktop-frameworks";
+    repo = "utils";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-XiOLVx9X2i+IWORde05P2cFulQRU/EQErbyr5fgZDY4=";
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
+    description = "Some utilities for DFL";
+    homepage = "https://gitlab.com/desktop-frameworks/utils";
+    changelog = "https://gitlab.com/desktop-frameworks/utils/-/blob/${finalAttrs.src.rev}/ChangeLog";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ arthsmn ];
+    platforms = lib.platforms.linux;
+  };
+})
