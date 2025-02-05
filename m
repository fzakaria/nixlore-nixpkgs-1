From: "Nadia Holmquist Pedersen" <nadia@nhp.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libretro-shaders-slang: init at 0-unstable-2025-02-14
Date: Wed, 05 Feb 2025 21:45:09 +0000
Message-ID: <379702.patch.f045d50d4e3b@nixpkgs.nixlore.dev>
In-Reply-To: <379702@nixpkgs.nixlore.dev>
References: <379702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379702/commits/f045d50d4e3bcea314b18aa15339425b39c62fdf
X-GitHub-Login: nadiaholmquist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../li/libretro-shaders-slang/package.nix     | 32 +++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/li/libretro-shaders-slang/package.nix

diff --git a/pkgs/by-name/li/libretro-shaders-slang/package.nix b/pkgs/by-name/li/libretro-shaders-slang/package.nix
new file mode 100644
index 000000000000..5aaf4ebf9fa0
--- /dev/null
+++ b/pkgs/by-name/li/libretro-shaders-slang/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  fetchFromGitHub,
+  stdenvNoCC,
+  unstableGitUpdater,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "libretro-shaders-slang";
+  version = "0-unstable-2025-02-14";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "slang-shaders";
+    rev = "130f589cd5a2f3e5df1d6607b82b6771bc8b8446";
+    hash = "sha256-ig+cE6MZNeY1Rx6ciSvLuxU0UyLPQLP5c5+lKpq4skA=";
+  };
+
+  dontConfigure = true;
+  dontBuild = true;
+  installFlags = "PREFIX=${placeholder "out"}";
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    description = "Slang shaders for use with RetroArch's shader system";
+    homepage = "https://github.com/libretro/slang-shaders";
+    license = lib.licenses.gpl3Only;
+    maintainers = [ lib.maintainers.nadiaholmquist ];
+    platforms = lib.platforms.all;
+  };
+}
