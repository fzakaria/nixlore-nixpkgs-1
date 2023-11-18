From: "Mikolaj Bajtkiewicz" <mikolaj.bajtkiewicz@tutanota.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buuf-nestort-icon-theme: init at 2023-11-17
Date: Sat, 18 Nov 2023 09:32:02 +0000
Message-ID: <268263.patch.66e03e60f946@nixpkgs.nixlore.dev>
In-Reply-To: <268263@nixpkgs.nixlore.dev>
References: <268263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268263/commits/66e03e60f946091ebc61f8b762d3f75c7f45ef37
X-GitHub-Login: sk4rd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  5 ++++
 .../icons/buuf-nestort-icon-theme/default.nix | 29 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 3 files changed, 36 insertions(+)
 create mode 100644 pkgs/data/icons/buuf-nestort-icon-theme/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index da13f66838ce..bc6247f12932 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -16570,6 +16570,11 @@
     githubId = 158321;
     name = "Stewart Mackenzie";
   };
+  sk4rd = {
+    github = "sk4rd";
+    githubId = 42469640;
+    name = "Mikolaj Bajtkiewicz";
+  };
   skovati = {
     github = "skovati";
     githubId = 49844593;
diff --git a/pkgs/data/icons/buuf-nestort-icon-theme/default.nix b/pkgs/data/icons/buuf-nestort-icon-theme/default.nix
new file mode 100644
index 000000000000..30bb3c13d3fd
--- /dev/null
+++ b/pkgs/data/icons/buuf-nestort-icon-theme/default.nix
@@ -0,0 +1,29 @@
+{ lib, stdenvNoCC, fetchgit }:
+
+stdenvNoCC.mkDerivation {
+  pname = "buuf-netsort-icon-theme";
+  version = "2023-11-17";
+
+  src = fetchgit {
+    url = "https://git.disroot.org/eudaimon/buuf-nestort.git";
+    rev = "e946fc5aafdc3f9ccc056bc8b70ab2489c676812";
+    hash = "sha256-phBREuCOMPLMSEUyYkgG37SDyTP95tNb/jtk93QQTvQ=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/icons/
+    cp -r . $out/share/icons/buuf-netsort-icon-theme
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "A whimsical and unique icon theme adapted for many desktops";
+    homepage = "https://git.disroot.org/eudaimon/buuf-nestort";
+    platforms = platforms.all;
+    license = licenses.cc-by-nc-sa-25;
+    maintainers = with maintainers; [ sk4rd ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e92dd9dbd6c3..c6d7c66575af 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4381,6 +4381,8 @@ with pkgs;
 
   buttercup-desktop = callPackage ../tools/security/buttercup-desktop { };
 
+  buuf-nestort-icon-theme = callPackage ../data/icons/buuf-nestort-icon-theme { };
+
   charles = charles4;
   inherit (callPackage ../applications/networking/charles {})
     charles3
