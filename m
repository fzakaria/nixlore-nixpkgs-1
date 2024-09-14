From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] calligraphy: init at 1.0.1
Date: Sat, 14 Sep 2024 08:59:45 +0000
Message-ID: <341777.patch.3e1544030cc3@nixpkgs.nixlore.dev>
In-Reply-To: <341777@nixpkgs.nixlore.dev>
References: <341777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341777/commits/3e1544030cc3487e108eca730ba8651b4717feea
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/calligraphy/package.nix | 61 +++++++++++++++++++++++++
 1 file changed, 61 insertions(+)
 create mode 100644 pkgs/by-name/ca/calligraphy/package.nix

diff --git a/pkgs/by-name/ca/calligraphy/package.nix b/pkgs/by-name/ca/calligraphy/package.nix
new file mode 100644
index 000000000000..88856bd21adc
--- /dev/null
+++ b/pkgs/by-name/ca/calligraphy/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitLab,
+  meson,
+  ninja,
+  pkg-config,
+  gobject-introspection,
+  wrapGAppsHook4,
+  desktop-file-utils,
+  libadwaita,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "calligraphy";
+  version = "1.0.1";
+  pyproject = false; # Built with meson
+
+  src = fetchFromGitLab {
+    domain = "gitlab.gnome.org";
+    owner = "GeopJr";
+    repo = "Calligraphy";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-Vqbrt8zS2PL4Fhc421DY+IkjD4nuGqSNTLlE8IYSmcI=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    gobject-introspection
+    wrapGAppsHook4
+    desktop-file-utils
+  ];
+
+  buildInputs = [
+    libadwaita
+  ];
+
+  dependencies = with python3Packages; [
+    pygobject3
+    pyfiglet
+  ];
+
+  dontWrapGApps = true;
+
+  makeWrapperArgs = [ "\${gappsWrapperArgs[@]}" ];
+
+  meta = {
+    description = "GTK tool turning text into ASCII banners";
+    homepage = "https://calligraphy.geopjr.dev";
+    license = with lib.licenses; [
+      gpl3Plus
+      # and
+      cc0
+    ];
+    mainProgram = "calligraphy";
+    maintainers = with lib.maintainers; [ aleksana ];
+    platforms = lib.platforms.linux;
+  };
+}
