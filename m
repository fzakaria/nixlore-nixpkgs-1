From: "iamanaws" <78835633+Iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] antu-icons: init at 2.0
Date: Sun, 06 Apr 2025 19:29:56 +0000
Message-ID: <396633.patch.f2a46eaf24a4@nixpkgs.nixlore.dev>
In-Reply-To: <396633@nixpkgs.nixlore.dev>
References: <396633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396633/commits/f2a46eaf24a41c9abfa2acdfe98c846ef3c38e36
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/antu-icons/package.nix | 40 ++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/an/antu-icons/package.nix

diff --git a/pkgs/by-name/an/antu-icons/package.nix b/pkgs/by-name/an/antu-icons/package.nix
new file mode 100644
index 000000000000..acf835f6c84e
--- /dev/null
+++ b/pkgs/by-name/an/antu-icons/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitLab,
+  hicolor-icon-theme,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "antu-icons";
+  version = "2.0"; # https://www.opendesktop.org/p/1188266/
+
+  src = fetchFromGitLab {
+    owner = "froodo_alexis";
+    repo = "Antu-icons";
+    rev = "a12a9e559b59c8ded47531e299a5516718ef9a28";
+    hash = "sha256-CLcr+X/b0moVEBV0O/dzCDq4w5G2+KRLUBdqKm0eAKA=";
+  };
+
+  propagatedBuildInputs = [ hicolor-icon-theme ];
+
+  dontDropIconThemeCache = true;
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/share/icons/antu-icons
+    cp -r * $out/share/icons/antu-icons
+
+    # Remove broken symlinks
+    find $out/share/icons/antu-icons -xtype l -delete
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Smooth icon theme designed for Plasma Desktop";
+    homepage = "https://gitlab.com/froodo_alexis/Antu-icons";
+    license = lib.licenses.cc-by-nc-sa-30;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ iamanaws ];
+  };
+}
