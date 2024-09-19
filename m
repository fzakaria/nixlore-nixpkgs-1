From: "LuoChen" <luochen1990@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] rime-ice: init at 0-unstable-2024-09-16
Date: Thu, 19 Sep 2024 02:46:41 +0000
Message-ID: <342933.patch.c31136cd3fad@nixpkgs.nixlore.dev>
In-Reply-To: <342933@nixpkgs.nixlore.dev>
References: <342933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342933/commits/c31136cd3fad1faffa0e2bb06f492693bf5cd672
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/rime-ice/package.nix | 37 ++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/ri/rime-ice/package.nix

diff --git a/pkgs/by-name/ri/rime-ice/package.nix b/pkgs/by-name/ri/rime-ice/package.nix
new file mode 100644
index 000000000000..0a40838a433a
--- /dev/null
+++ b/pkgs/by-name/ri/rime-ice/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  unstableGitUpdater,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "rime-ice";
+  version = "0-unstable-2024-09-16";
+
+  src = fetchFromGitHub {
+    owner = "iDvel";
+    repo = "rime-ice";
+    rev = "2ea99c5e4f3afaa24ebef61d17ea097557ca36b3";
+    hash = "sha256-AzH1rZFqEH8sovZZfJykvsEmCedEZWigQFHWHl6/PdE=";
+  };
+
+  installPhase = ''
+    mkdir -p $out/share/rime-data
+    rm -rf ./others
+    cp -r ./* $out/share/rime-data
+  '';
+
+  passthru.updateScript = unstableGitUpdater {
+    branch = "main";
+    hardcodeZeroVersion = true;
+  };
+
+  meta = {
+    description = "Rime 配置：雾凇拼音 | 长期维护的简体词库";
+    homepage = "https://github.com/iDvel/rime-ice";
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ luochen1990 ];
+  };
+}
