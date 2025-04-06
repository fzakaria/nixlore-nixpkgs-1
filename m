From: "iamanaws" <78835633+Iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kuyen-icons: init at 2.0
Date: Sun, 06 Apr 2025 19:29:55 +0000
Message-ID: <396633.patch.8b5ee78f1940@nixpkgs.nixlore.dev>
In-Reply-To: <396633@nixpkgs.nixlore.dev>
References: <396633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396633/commits/8b5ee78f19401c975fa110362596e0564dfd61a0
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kuyen-icons/package.nix | 40 +++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/ku/kuyen-icons/package.nix

diff --git a/pkgs/by-name/ku/kuyen-icons/package.nix b/pkgs/by-name/ku/kuyen-icons/package.nix
new file mode 100644
index 000000000000..9b753777d182
--- /dev/null
+++ b/pkgs/by-name/ku/kuyen-icons/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitLab,
+  hicolor-icon-theme,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "kuyen-icons";
+  version = "2.0"; # https://www.opendesktop.org/p/1290492/
+
+  src = fetchFromGitLab {
+    owner = "froodo_alexis";
+    repo = "kuyen-icons";
+    rev = "7d4fdecf7121ae6077e5d22501a13ba5eb54a9f6";
+    hash = "sha256-28AAcjg8f0FWwbYeYOMX5OJX2eYL6/a3dgu1HlkW2ZU=";
+  };
+
+  propagatedBuildInputs = [ hicolor-icon-theme ];
+
+  dontDropIconThemeCache = true;
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/share/icons/kuyen-icons
+    cp -r * $out/share/icons/kuyen-icons
+
+    # Remove broken symlinks
+    find $out/share/icons/kuyen-icons -xtype l -delete
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Colourful flat theme designed for Plasma desktop";
+    homepage = "https://gitlab.com/froodo_alexis/kuyen-icons";
+    license = lib.licenses.cc-by-nc-sa-30;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ iamanaws ];
+  };
+}
