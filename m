From: "Davi Reis" <dreisss.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zed-sans: init at 1.2.0, zed-mono: init at 1.2.0
Date: Wed, 10 Jan 2024 14:49:46 +0000
Message-ID: <280043.patch.f77ac5b53162@nixpkgs.nixlore.dev>
In-Reply-To: <280043@nixpkgs.nixlore.dev>
References: <280043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280043/commits/f77ac5b53162fb7ab2e249af6e57f5cd63046d0f
X-GitHub-Login: dreisss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/zed-mono/default.nix | 28 ++++++++++++++++++++++++++++
 pkgs/data/fonts/zed-sans/default.nix | 28 ++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix      |  4 ++++
 3 files changed, 60 insertions(+)
 create mode 100644 pkgs/data/fonts/zed-mono/default.nix
 create mode 100644 pkgs/data/fonts/zed-sans/default.nix

diff --git a/pkgs/data/fonts/zed-mono/default.nix b/pkgs/data/fonts/zed-mono/default.nix
new file mode 100644
index 000000000000..19223160e282
--- /dev/null
+++ b/pkgs/data/fonts/zed-mono/default.nix
@@ -0,0 +1,28 @@
+{ lib, stdenvNoCC, fetchzip }:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "zed-mono";
+  version = "1.2.0";
+
+  src = fetchzip {
+    url = "https://github.com/zed-industries/zed-fonts/releases/download/${version}/zed-mono-${version}.zip";
+    stripRoot = false;
+    hash = "sha256-k9N9kWK2JvdDlGWgIKbRTcRLMyDfYdf3d3QTlA1iIEQ=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 *.ttf -t $out/share/fonts/truetype
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "The Zed Mono typeface, custom built from Iosevka";
+    homepage = "https://github.com/zed-industries/zed-fonts";
+    license = licenses.ofl;
+    maintainers = [ ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/data/fonts/zed-sans/default.nix b/pkgs/data/fonts/zed-sans/default.nix
new file mode 100644
index 000000000000..406144c84b8a
--- /dev/null
+++ b/pkgs/data/fonts/zed-sans/default.nix
@@ -0,0 +1,28 @@
+{ lib, stdenvNoCC, fetchzip }:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "zed-sans";
+  version = "1.2.0";
+
+  src = fetchzip {
+    url = "https://github.com/zed-industries/zed-fonts/releases/download/${version}/zed-sans-${version}.zip";
+    stripRoot = false;
+    hash = "sha256-BF18dD0UE8Q4oDEcCf/mBkbmP6vCcB2vAodW6t+tocs=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 *.ttf -t $out/share/fonts/truetype
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "The Zed Sans typeface, custom built from Iosevka";
+    homepage = "https://github.com/zed-industries/zed-fonts";
+    license = licenses.ofl;
+    maintainers = [ ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 20a9726b6882..5f9c18a86d40 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -42035,4 +42035,8 @@ with pkgs;
   insulator2 = callPackage ../applications/misc/insulator2 {};
 
   animdl = python3Packages.callPackage ../applications/video/animdl { };
+
+  zed-sans = callPackage ../data/fonts/zed-sans { };
+
+  zed-mono = callPackage .../data/fonts/zed-mono { };
 }
