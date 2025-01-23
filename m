From: "ners" <ners@gmx.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libu2f-emu: init at 0.1.0
Date: Thu, 23 Jan 2025 01:35:41 +0000
Message-ID: <375966.patch.ed66bce5a016@nixpkgs.nixlore.dev>
In-Reply-To: <375966@nixpkgs.nixlore.dev>
References: <375966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375966/commits/ed66bce5a0164e948dabf6b666d122d78d6365c3
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libu2f-emu/package.nix | 45 ++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/li/libu2f-emu/package.nix

diff --git a/pkgs/by-name/li/libu2f-emu/package.nix b/pkgs/by-name/li/libu2f-emu/package.nix
new file mode 100644
index 000000000000..786a36261d64
--- /dev/null
+++ b/pkgs/by-name/li/libu2f-emu/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  autoconf-archive,
+  pkg-config,
+  openssl,
+  gtest,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libu2f-emu";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "eveldun";
+    repo = "libu2f-emu";
+    tag = version;
+    hash = "sha256-VExtT1AFJUTNlZ+MdnwpbnY8lMaAtg7q5fD9inVdgK4=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    autoconf-archive
+    pkg-config
+  ];
+
+  buildInputs = [ openssl ];
+
+  checkInputs = [ gtest ];
+
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=deprecated-declarations";
+
+  passthru.updateScript = gitUpdater { };
+
+  meta = {
+    description = "Universal 2nd Factor (U2F) Emulation C Library";
+    homepage = "https://github.com/eveldun/libu2f-emu";
+    license = lib.licenses.gpl2Only;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ ners ];
+  };
+}
