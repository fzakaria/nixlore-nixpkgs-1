From: "Nymana" <andre.nyman@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] maunium-stickerpicker: Adhere to package naming convention
Date: Tue, 05 Mar 2024 15:06:38 +0000
Message-ID: <293520.patch.18682920ced1@nixpkgs.nixlore.dev>
In-Reply-To: <293520@nixpkgs.nixlore.dev>
References: <293520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293520/commits/18682920ced105c6442b7201cb0bf6d538567cf8
X-GitHub-Login: hex3562
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ma/maunium-stickerpicker/package.nix      | 40 +++++++++++++++++++
 .../servers/maunium-stickerpicker/default.nix | 40 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 40 insertions(+), 42 deletions(-)
 create mode 100644 pkgs/by-name/ma/maunium-stickerpicker/package.nix
 delete mode 100644 pkgs/servers/maunium-stickerpicker/default.nix

diff --git a/pkgs/by-name/ma/maunium-stickerpicker/package.nix b/pkgs/by-name/ma/maunium-stickerpicker/package.nix
new file mode 100644
index 000000000000..6a126ca3d51f
--- /dev/null
+++ b/pkgs/by-name/ma/maunium-stickerpicker/package.nix
@@ -0,0 +1,40 @@
+{ lib
+, fetchFromGitHub
+, python3
+}:
+
+python3.pkgs.buildPythonPackage rec {
+  pname = "maunium-stickerpicker";
+  version = "master-2022-11-15";
+
+  src = fetchFromGitHub {
+    owner = "maunium";
+    repo = "stickerpicker";
+    rev = "f59406a47a6778cd402e656ffb64f667335f665a";
+    sha256 = "sha256-5Kbok9vJIlOti+ikpJXv2skdADhQQTjX5mVmBTM0wGU=";
+  };
+
+  propagatedBuildInputs = with python3.pkgs; [
+    python-magic
+    cryptg
+    telethon
+    pillow
+    yarl
+    aiohttp
+  ];
+
+  doCheck = false; # Upstream has no tests
+
+  postInstall = ''
+    cp -r web $out/web
+    cp packs/* $out/web/packs
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/maunium/stickerpicker";
+    description = "A fast and simple Matrix sticker picker widget. Tested on Element Web, Android & iOS.";
+    license = licenses.agpl3;
+    platforms = platforms.linux;
+  };
+}
+
diff --git a/pkgs/servers/maunium-stickerpicker/default.nix b/pkgs/servers/maunium-stickerpicker/default.nix
deleted file mode 100644
index 6a126ca3d51f..000000000000
--- a/pkgs/servers/maunium-stickerpicker/default.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{ lib
-, fetchFromGitHub
-, python3
-}:
-
-python3.pkgs.buildPythonPackage rec {
-  pname = "maunium-stickerpicker";
-  version = "master-2022-11-15";
-
-  src = fetchFromGitHub {
-    owner = "maunium";
-    repo = "stickerpicker";
-    rev = "f59406a47a6778cd402e656ffb64f667335f665a";
-    sha256 = "sha256-5Kbok9vJIlOti+ikpJXv2skdADhQQTjX5mVmBTM0wGU=";
-  };
-
-  propagatedBuildInputs = with python3.pkgs; [
-    python-magic
-    cryptg
-    telethon
-    pillow
-    yarl
-    aiohttp
-  ];
-
-  doCheck = false; # Upstream has no tests
-
-  postInstall = ''
-    cp -r web $out/web
-    cp packs/* $out/web/packs
-  '';
-
-  meta = with lib; {
-    homepage = "https://github.com/maunium/stickerpicker";
-    description = "A fast and simple Matrix sticker picker widget. Tested on Element Web, Android & iOS.";
-    license = licenses.agpl3;
-    platforms = platforms.linux;
-  };
-}
-
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c105f2290aff..a52ea0f43ace 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10044,8 +10044,6 @@ with pkgs;
 
   mautrix-whatsapp = callPackage ../servers/mautrix-whatsapp { };
 
-  maunium-stickerpicker = callPackage ../servers/maunium-stickerpicker { };
-
   mcfly = callPackage ../tools/misc/mcfly { };
 
   m2r = with python3Packages; toPythonApplication m2r;
