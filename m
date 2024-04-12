From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rethink-sans: init at 0-unstable-2023-10-11
Date: Fri, 12 Apr 2024 11:08:28 +0000
Message-ID: <303589.patch.7847ad3bc603@nixpkgs.nixlore.dev>
In-Reply-To: <303589@nixpkgs.nixlore.dev>
References: <303589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303589/commits/7847ad3bc6039ca354d33cfeb51aab4f351c7c42
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/rethink-sans/package.nix | 33 ++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/re/rethink-sans/package.nix

diff --git a/pkgs/by-name/re/rethink-sans/package.nix b/pkgs/by-name/re/rethink-sans/package.nix
new file mode 100644
index 000000000000..c99ef897fead
--- /dev/null
+++ b/pkgs/by-name/re/rethink-sans/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+}:
+stdenvNoCC.mkDerivation {
+  pname = "rethink-sans";
+  version = "0-unstable-2023-10-11";
+
+  src = fetchFromGitHub {
+    owner = "hans-thiessen";
+    repo = "Rethink-Sans";
+    rev = "20d5980cd14ce827e82d7fc58d758f7cc5086c91";
+    hash = "sha256-qoiruy6cSE4Aew3fboYv1lOHDjuFoTMzJqT3xhRkXB8=";
+  };
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm644 fonts/variable/*.ttf fonts/ttf/*.ttf -t $out/share/fonts/truetype
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Humble open source font built on the shoulders of DM Sans and Poppins";
+    homepage = "https://github.com/hans-thiessen/Rethink-Sans";
+    license = lib.licenses.ofl;
+    maintainers = with lib.maintainers; [ pluiedev ];
+    platforms = lib.platforms.all;
+  };
+}
