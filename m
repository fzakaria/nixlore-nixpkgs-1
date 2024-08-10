From: "wrocket" <152736998+wrocketdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] Initial commit
Date: Sat, 10 Aug 2024 23:10:39 +0000
Message-ID: <333794.patch.d6347da83085@nixpkgs.nixlore.dev>
In-Reply-To: <333794@nixpkgs.nixlore.dev>
References: <333794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333794/commits/d6347da83085847dca7887cb9ce9bb8d94cf02cc
X-GitHub-Login: wrocketdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  5 ++
 .../themes/pedro-raccoon-plymouth/default.nix | 47 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 54 insertions(+)
 create mode 100644 pkgs/data/themes/pedro-raccoon-plymouth/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 210887fdb6a7..c3e9a26b711e 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -22165,6 +22165,11 @@
     githubId = 6162814;
     keys = [ { fingerprint = "21E1 6B8D 2EE8 7530 6A6C  9968 D830 77B9 9F8C 6643"; } ];
   };
+  wrocket = {
+    name = "wrocketdev";
+    github = "wrocket";
+    githubId = 152736998;
+  };
   wscott = {
     email = "wsc9tt@gmail.com";
     github = "wscott";
diff --git a/pkgs/data/themes/pedro-raccoon-plymouth/default.nix b/pkgs/data/themes/pedro-raccoon-plymouth/default.nix
new file mode 100644
index 000000000000..708937bf9ff6
--- /dev/null
+++ b/pkgs/data/themes/pedro-raccoon-plymouth/default.nix
@@ -0,0 +1,47 @@
+{
+  stdenvNoCC,
+  fetchFromGitHub,
+  lib,
+  unstableGitUpdater,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "pedro-raccoon-plymouth";
+  version = "1.1";
+
+  src = fetchFromGitHub {
+    owner = "FilaCo";
+    repo = "pedro-raccoon-plymouth";
+    rev = "01ff1f44d5cac1a2fe961a67b70dd6af1cf7fa8a";
+    hash = "sha256-L+jfH2edHN6kqqjpAesRr317ih3r4peGklRwvziksHE=";
+  };
+
+  postPatch = ''
+    # Remove not needed files
+    rm README.md LICENSE
+  '';
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/share/plymouth/themes/pedro-raccoon
+    cp pedro-raccoon/* $out/share/plymouth/themes/pedro-raccoon
+    substituteInPlace $out/share/plymouth/themes/pedro-raccoon/pedro-raccoon.plymouth \
+      --replace-fail "/usr/" "$out/"
+    runHook postInstall
+  '';
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    description = "Simple Pedro racoon meme Plymouth theme.";
+    longDescription = ''
+      Simple Pedro racoon meme Plymouth theme.
+    '';
+    homepage = "https://github.com/storax/plymouth-matrix-theme";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ wrocket ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f7ebe9d7b5c1..0192ad94b9b1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27554,6 +27554,8 @@ with pkgs;
 
   adi1090x-plymouth-themes = callPackage ../data/themes/adi1090x-plymouth-themes { };
 
+  pedro-raccoon-plymouth = callPackage ../data/themes/pedro-raccoon-plymouth { };
+
   adwaita-qt = libsForQt5.callPackage ../data/themes/adwaita-qt { };
 
   adwaita-qt6 = qt6Packages.callPackage ../data/themes/adwaita-qt {
