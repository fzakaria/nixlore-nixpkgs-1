From: "amusingimpala75" <69653100+amusingimpala75@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] sbarlua: init at 0-unstable-2024-10-12
Date: Thu, 13 Mar 2025 01:35:33 +0000
Message-ID: <389411.patch.7ba8acfe109c@nixpkgs.nixlore.dev>
In-Reply-To: <389411@nixpkgs.nixlore.dev>
References: <389411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389411/commits/7ba8acfe109cfad18536af0639f0456687477a4c
X-GitHub-Login: amusingimpala75
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sb/sbarlua/package.nix | 40 +++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/sb/sbarlua/package.nix

diff --git a/pkgs/by-name/sb/sbarlua/package.nix b/pkgs/by-name/sb/sbarlua/package.nix
new file mode 100644
index 000000000000..14a550e176fb
--- /dev/null
+++ b/pkgs/by-name/sb/sbarlua/package.nix
@@ -0,0 +1,40 @@
+{
+  lua54Packages,
+  gcc,
+  darwin,
+  fetchFromGitHub,
+  readline,
+  lib,
+  ...
+}:
+lua54Packages.buildLuaPackage {
+  name = "sbarlua";
+  pname = "sbarlua";
+  version = "0-unstable-2024-10-12";
+
+  src = fetchFromGitHub {
+    owner = "FelixKratz";
+    repo = "SbarLua";
+    rev = "437bd2031da38ccda75827cb7548e7baa4aa9978";
+    sha256 = "sha256-F0UfNxHM389GhiPQ6/GFbeKQq5EvpiqQdvyf7ygzkPg=";
+  };
+
+  buildInputs = [
+    gcc
+    darwin.apple_sdk.frameworks.CoreFoundation
+    readline
+  ];
+
+  installPhase = ''
+    mkdir -p $out/lib/lua/5.4/
+    cp bin/sketchybar.so $out/lib/lua/5.4
+  '';
+
+  meta = {
+    description = "Lua bindings for configuring Sketchybar macOS Window Manager";
+    homepage = "https://github.com/FelixKratz/SbarLua";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ amusingimpala75 ];
+    platforms = lib.platforms.darwin;
+  };
+}
