From: "pagedmov" <kylerclay@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] breezex-cursor: init at 2.0.1
Date: Fri, 15 Nov 2024 07:16:40 +0000
Message-ID: <356086.patch.f2733ff74788@nixpkgs.nixlore.dev>
In-Reply-To: <356086@nixpkgs.nixlore.dev>
References: <356086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356086/commits/f2733ff7478862691e94d88bcaf76040ff04010a
X-GitHub-Login: km-clay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/breezex-cursor/package.nix | 51 ++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/br/breezex-cursor/package.nix

diff --git a/pkgs/by-name/br/breezex-cursor/package.nix b/pkgs/by-name/br/breezex-cursor/package.nix
new file mode 100644
index 000000000000..395618fbad40
--- /dev/null
+++ b/pkgs/by-name/br/breezex-cursor/package.nix
@@ -0,0 +1,51 @@
+{
+  stdenvNoCC,
+  fetchFromGitHub,
+  fetchzip,
+  clickgen,
+  nix-update-script,
+  lib,
+}:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "breezex-cursor";
+  version = "2.0.1";
+
+  src = fetchFromGitHub {
+    owner = "ful1e5";
+    repo = "BreezeX_Cursor";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-P9LgQb3msq6YydK5RIk5yykUd9SL2GQbC4aH4F8LUF0=";
+  };
+
+  nativeBuildInputs = [ clickgen ];
+
+  bitmaps = fetchzip {
+    url = "https://github.com/ful1e5/BreezeX_Cursor/releases/download/v2.0.1/bitmaps.zip";
+    hash = "sha256-JncEE+G4tPgcLgabe/dD7DOVMLOWCI7e+3VdmXuZSo8=";
+  };
+
+  buildPhase = ''
+    runHook preBuild
+    ctgen configs/x.build.toml -p x11 -d "$bitmaps/BreezeX-Dark" -n "BreezeX-Dark" -c "Extended KDE Dark (v2.0.1)"
+    ctgen configs/x.build.toml -p x11 -d "$bitmaps/BreezeX-Black" -n "BreezeX-Black" -c "Extended KDE Black (v2.0.1)"
+    ctgen configs/x.build.toml -p x11 -d "$bitmaps/BreezeX-Light" -n "BreezeX-Light" -c "Extended KDE Light (v2.0.1)"
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    install -dm 0755 $out/share/icons
+    cp -rf themes/* $out/share/icons/
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Extended KDE cursor theme, inspired by KDE Breeze";
+    homepage = "https://github.com/ful1e5/BreezeX_Cursor";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ pagedMov ];
+  };
+}
