From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sbarlua: init at unstable-2024-08-12
Date: Thu, 22 May 2025 02:37:30 +0000
Message-ID: <409620.patch.2f4fc457c5f6@nixpkgs.nixlore.dev>
In-Reply-To: <409620@nixpkgs.nixlore.dev>
References: <409620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409620/commits/2f4fc457c5f6540edd395c077528ee426acd990b
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Austin Horstman <khaneliman12@gmail.com>
---
 pkgs/by-name/sb/sbarlua/package.nix | 32 +++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/sb/sbarlua/package.nix

diff --git a/pkgs/by-name/sb/sbarlua/package.nix b/pkgs/by-name/sb/sbarlua/package.nix
new file mode 100644
index 000000000000..1d7bdfc4a870
--- /dev/null
+++ b/pkgs/by-name/sb/sbarlua/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  fetchFromGitHub,
+  gcc,
+  lua54Packages,
+  readline,
+}:
+lua54Packages.buildLuaPackage {
+  pname = "sbarLua";
+  version = "0-unstable-2024-08-12";
+
+  src = fetchFromGitHub {
+    owner = "FelixKratz";
+    repo = "SbarLua";
+    rev = "437bd2031da38ccda75827cb7548e7baa4aa9978";
+    hash = "sha256-F0UfNxHM389GhiPQ6/GFbeKQq5EvpiqQdvyf7ygzkPg=";
+  };
+
+  nativeBuildInputs = [ gcc ];
+
+  buildInputs = [ readline ];
+
+  makeFlags = [ "INSTALL_DIR=$(out)/lib/lua/${lua54Packages.lua.luaversion}" ];
+
+  meta = {
+    description = "Lua API for SketchyBar";
+    homepage = "https://github.com/FelixKratz/SbarLua/";
+    license = lib.licenses.gpl3;
+    maintainers = [ lib.maintainers.khaneliman ];
+    platforms = lib.platforms.darwin;
+  };
+}
