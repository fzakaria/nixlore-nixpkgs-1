From: "iamanaws" <78835633+Iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/24] kuyen-icon-theme: init at 747e0e01
Date: Sun, 14 Jan 2024 06:28:11 +0000
Message-ID: <280874.patch.3957d18dce5d@nixpkgs.nixlore.dev>
In-Reply-To: <280874@nixpkgs.nixlore.dev>
References: <280874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280874/commits/3957d18dce5d874f3f02ce948d8172d0bf8d7e56
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/icons/kuyen-icon-theme/default.nix | 30 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/data/icons/kuyen-icon-theme/default.nix

diff --git a/pkgs/data/icons/kuyen-icon-theme/default.nix b/pkgs/data/icons/kuyen-icon-theme/default.nix
new file mode 100644
index 000000000000..55a2fd8f1878
--- /dev/null
+++ b/pkgs/data/icons/kuyen-icon-theme/default.nix
@@ -0,0 +1,30 @@
+{ lib, stdenvNoCC, fetchFromGitLab, gtk3 }:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "kuyen-icon-theme";
+  version = "747e0e01";
+
+  src = fetchFromGitLab {
+    owner = "froodo_alexis";
+    repo = "kuyen-icons";
+    rev = version;
+    sha256 = "sha256-6BK6+6CZhcPgDNuBIF9cYXGwS414NlL+KvRdsDzziaQ=";
+  };
+
+  nativeBuildInputs = [ gtk3 ];
+
+  dontDropIconThemeCache = true;
+
+  installPhase = ''
+    mkdir -p $out/share/icons/kuyen-icons
+    cp -r * $out/share/icons/kuyen-icons
+  '';
+
+  meta = with lib; {
+    description = "A colourful flat theme designed for Plasma desktop";
+    homepage = "https://gitlab.com/froodo_alexis/kuyen-icons";
+    license = licenses.cc-by-nc-sa-30;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ iamanaws ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 02730ae63352..a7ef484f3c0c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -29464,6 +29464,8 @@ with pkgs;
 
   kreative-square-fonts = callPackage ../data/fonts/kreative-square-fonts { };
 
+  kuyen-icon-theme = callPackage ../data/icons/kuyen-icon-theme { };
+
   la-capitaine-icon-theme = callPackage ../data/icons/la-capitaine-icon-theme {
     inherit (plasma5Packages) breeze-icons;
     inherit (pantheon) elementary-icon-theme;
