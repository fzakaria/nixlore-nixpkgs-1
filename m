From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] atkinson-hyperlegible-next: init at 2.001-unstable-2025-02-21
Date: Sun, 23 Feb 2025 03:58:26 +0000
Message-ID: <384429.patch.41fe4cfdcd0d@nixpkgs.nixlore.dev>
In-Reply-To: <384429@nixpkgs.nixlore.dev>
References: <384429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384429/commits/41fe4cfdcd0d2809bc074abd2e4df86852f5ec8b
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../at/atkinson-hyperlegible-next/package.nix | 36 +++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/at/atkinson-hyperlegible-next/package.nix

diff --git a/pkgs/by-name/at/atkinson-hyperlegible-next/package.nix b/pkgs/by-name/at/atkinson-hyperlegible-next/package.nix
new file mode 100644
index 000000000000..639b4d5040da
--- /dev/null
+++ b/pkgs/by-name/at/atkinson-hyperlegible-next/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "atkinson-hyperlegible-next";
+  version = "2.001-unstable-2025-02-21";
+
+  src = fetchFromGitHub {
+    owner = "googlefonts";
+    repo = "atkinson-hyperlegible-next";
+    rev = "7925f50f649b3813257faf2f4c0b381011f434f1";
+    hash = "sha256-LhwfYI5Z6BhO7OaY/RwXT7r3WYiUY9AO2HL3MmhPpQY=";
+  };
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 -t $out/share/fonts/opentype fonts/otf/*
+    install -Dm644 -t $out/share/fonts/variable fonts/variable/*
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "New (2024) second version of the Atkinson Hyperlegible fonts";
+    homepage = "https://www.brailleinstitute.org/freefont/";
+    license = lib.licenses.ofl;
+    maintainers = with lib.maintainers; [ pancaek ];
+    platforms = lib.platforms.all;
+  };
+}
