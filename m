From: "Guanran Wang" <guanran928@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fcitx5-inflex-themes: init at 0-unstable-2024-11-11
Date: Sat, 23 Nov 2024 18:32:36 +0000
Message-ID: <358534.patch.df9fce6aea24@nixpkgs.nixlore.dev>
In-Reply-To: <358534@nixpkgs.nixlore.dev>
References: <358534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358534/commits/df9fce6aea2403b7dadab6462efe4671790fb52d
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fc/fcitx5-inflex-themes/package.nix       | 38 +++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/fc/fcitx5-inflex-themes/package.nix

diff --git a/pkgs/by-name/fc/fcitx5-inflex-themes/package.nix b/pkgs/by-name/fc/fcitx5-inflex-themes/package.nix
new file mode 100644
index 000000000000..160fd36f2294
--- /dev/null
+++ b/pkgs/by-name/fc/fcitx5-inflex-themes/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  jdupes,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "fcitx5-inflex-themes";
+  version = "0-unstable-2024-11-11";
+
+  src = fetchFromGitHub {
+    owner = "sanweiya";
+    repo = "fcitx5-inflex-themes";
+    rev = "86d0a36eae2145de38d9c8bcfcb59f3b5ab6cb37";
+    hash = "sha256-YyToQdVieRepGeW1CRBFH9VO7CtO8r7xCO9/79V+vlA=";
+  };
+
+  nativeBuildInputs = [ jdupes ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/fcitx5/themes
+    cp -r *inflex* $out/share/fcitx5/themes
+    jdupes --quiet --link-soft --recurse $out/share
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Aesthetic, modern fcitx5 theme featuring sharp-edged rectangle design";
+    homepage = "https://github.com/sanweiya/fcitx5-inflex-themes";
+    license = lib.licenses.bsd2;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ Guanran928 ];
+  };
+}
