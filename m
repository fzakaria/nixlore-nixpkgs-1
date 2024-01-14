From: "iamanaws" <78835633+Iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/24] antu-icon-theme: init at ff16444b
Date: Sun, 14 Jan 2024 06:28:12 +0000
Message-ID: <280874.patch.25ec3209a859@nixpkgs.nixlore.dev>
In-Reply-To: <280874@nixpkgs.nixlore.dev>
References: <280874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280874/commits/25ec3209a859a623412f0a65213ff3fb96285505
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/icons/antu-icon-theme/default.nix | 30 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/data/icons/antu-icon-theme/default.nix

diff --git a/pkgs/data/icons/antu-icon-theme/default.nix b/pkgs/data/icons/antu-icon-theme/default.nix
new file mode 100644
index 000000000000..39848c31162e
--- /dev/null
+++ b/pkgs/data/icons/antu-icon-theme/default.nix
@@ -0,0 +1,30 @@
+{ lib, stdenvNoCC, fetchFromGitLab, gtk3 }:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "antu-icon-theme";
+  version = "ff16444b";
+
+  src = fetchFromGitLab {
+    owner = "froodo_alexis";
+    repo = "antu-icons";
+    rev = version;
+    sha256 = "sha256-CLcr+X/b0moVEBV0O/dzCDq4w5G2+KRLUBdqKm0eAKA=";
+  };
+
+  nativeBuildInputs = [ gtk3 ];
+
+  dontDropIconThemeCache = true;
+
+  installPhase = ''
+    mkdir -p $out/share/icons/antu-icons
+    cp -r * $out/share/icons/antu-icons
+  '';
+
+  meta = with lib; {
+    description = "A smooth icon theme designed for Plasma Desktop";
+    homepage = "https://gitlab.com/froodo_alexis/Antu-icons";
+    license = licenses.cc-by-nc-sa-30;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ iamanaws ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a7ef484f3c0c..f8141088f9fc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -29028,6 +29028,8 @@ with pkgs;
 
   ant-nebula-theme = callPackage ../data/themes/ant-theme/ant-nebula.nix { };
 
+  antu-icon-theme = callPackage ../data/icons/antu-icon-theme { };
+
   arc-icon-theme = callPackage ../data/icons/arc-icon-theme { };
 
   arc-kde-theme = callPackage ../data/themes/arc-kde { };
