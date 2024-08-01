From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cyberpunk-neon: init at 0-unstable-2024-02-23
Date: Thu, 01 Aug 2024 01:13:11 +0000
Message-ID: <331410.patch.43e57e455eda@nixpkgs.nixlore.dev>
In-Reply-To: <331410@nixpkgs.nixlore.dev>
References: <331410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331410/commits/43e57e455edaafe99151f6c5ca892c72f1aaaa5b
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cy/cyberpunk-neon/package.nix | 61 ++++++++++++++++++++++
 1 file changed, 61 insertions(+)
 create mode 100644 pkgs/by-name/cy/cyberpunk-neon/package.nix

diff --git a/pkgs/by-name/cy/cyberpunk-neon/package.nix b/pkgs/by-name/cy/cyberpunk-neon/package.nix
new file mode 100644
index 000000000000..f0a2f6f41d20
--- /dev/null
+++ b/pkgs/by-name/cy/cyberpunk-neon/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  unzip,
+  unstableGitUpdater,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "cyberpunk-neon";
+  version = "0-unstable-2024-02-23";
+
+  src = fetchFromGitHub {
+    owner = "Roboron3042";
+    repo = "Cyberpunk-Neon";
+    rev = "258b3956a677d56df3027f3d08eabf07da936ec3";
+    hash = "sha256-00scMHUgesgEmE9naC/AJ9mCRz325jT5WN0uo+u2s6k=";
+  };
+
+  outputs = [
+    "out"
+    "gtk"
+    "kde"
+    "konsole"
+    "tilix"
+  ];
+
+  nativeBuildInputs = [ unzip ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dt $out/share/doc/cyberpunk-neon/ README.md
+
+    mkdir -p $gtk/share/themes
+    unzip gtk/materia-cyberpunk-neon.zip -d $gtk/share/themes/
+    unzip gtk/oomox-cyberpunk-neon.zip -d $gtk/share/themes/
+
+    install -Dt $kde/share/color-schemes kde/cyberpunk-neon.colors
+
+    install -Dt $konsole/share/konsole terminal/konsole/cyberpunk-neon.colorscheme
+
+    install -Dt $tilix/share/tilix/schemes terminal/tilix/cyberpunk-neon.json
+
+    runHook postInstall
+  '';
+
+  strictDeps = true;
+
+  passthru = {
+    updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
+  };
+
+  meta = {
+    homepage = "https://github.com/Roboron3042/Cyberpunk-Neon";
+    description = "Neon themes for many programs";
+    license = lib.licenses.cc-by-sa-40;
+    maintainers = with lib.maintainers; [ AndersonTorres ];
+    platforms = lib.platforms.all;
+  };
+}
