From: "Tom Hubrecht" <tom@hubrecht.ovh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] react-jsx-i18n: init at 0.4.0
Date: Wed, 03 Jan 2024 12:12:13 +0000
Message-ID: <278472.patch.dc18d77c985c@nixpkgs.nixlore.dev>
In-Reply-To: <278472@nixpkgs.nixlore.dev>
References: <278472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278472/commits/dc18d77c985c31408d9648f435ea199c973cae05
X-GitHub-Login: Tom-Hubrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/react-jsx-i18n/package.nix | 28 ++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/re/react-jsx-i18n/package.nix

diff --git a/pkgs/by-name/re/react-jsx-i18n/package.nix b/pkgs/by-name/re/react-jsx-i18n/package.nix
new file mode 100644
index 000000000000..3bf78ac1614b
--- /dev/null
+++ b/pkgs/by-name/re/react-jsx-i18n/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+}:
+
+buildNpmPackage rec {
+  pname = "react-jsx-i18n";
+  version = "0.4.0";
+
+  src = fetchFromGitHub {
+    owner = "indico";
+    repo = "react-jsx-i18n";
+    rev = "v${version}";
+    hash = "sha256-GQbjKG3Nr57cMVudCKA4Mo6aopsSrVQ9tyTvYciLv/s=";
+  };
+
+  npmDepsHash = "sha256-JK2Z18agCXEAMu6hBpYDHc+RmmwlIpHoOXexda+pauA=";
+
+  meta = with lib; {
+    description = "Gettext-enhanced React components";
+    homepage = "https://github.com/indico/react-jsx-i18n";
+    license = licenses.mit;
+    maintainers = with maintainers; [ thubrecht ];
+    mainProgram = "react-jsx-i18n";
+    platforms = platforms.all;
+  };
+}
