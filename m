From: "ziguana" <git@ziguana.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] edfbrowser: init at 2.05
Date: Wed, 27 Dec 2023 18:50:43 +0000
Message-ID: <277155.patch.4cb47feeec77@nixpkgs.nixlore.dev>
In-Reply-To: <277155@nixpkgs.nixlore.dev>
References: <277155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277155/commits/4cb47feeec779fb414f700b7cece4ab9dcbb72c7
X-GitHub-Login: Jingles52
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/edfbrowser/default.nix | 30 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/applications/misc/edfbrowser/default.nix

diff --git a/pkgs/applications/misc/edfbrowser/default.nix b/pkgs/applications/misc/edfbrowser/default.nix
new file mode 100644
index 000000000000..50bf84a51f67
--- /dev/null
+++ b/pkgs/applications/misc/edfbrowser/default.nix
@@ -0,0 +1,30 @@
+{ lib, stdenv, fetchFromGitLab, qmake, qtbase, wrapQtAppsHook }:
+
+stdenv.mkDerivation rec {
+  pname = "edfbrowser";
+  version = "2.05";
+
+  src = fetchFromGitLab {
+    owner = "Teuniz";
+    repo = "EDFbrowser";
+    rev = "v${version}";
+    sha256 = "sha256-ISJAWqsBYm65fiv9ju0TD2idUkmwpq21M50rNhOk5ys=";
+  };
+
+  nativeBuildInputs = [ qmake wrapQtAppsHook ];
+  cmakeDir = "EDFbrowser";
+  buildInputs = [ qtbase ];
+
+  prePatch = ''
+    substituteInPlace edfbrowser.pro --replace "/usr" "$out"
+  '';
+
+  meta = with lib; {
+    description = "EDF+ and BDF+ viewer and toolbox";
+    homepage = "https://gitlab.com/Teuniz/EDFbrowser";
+    license = licenses.gpl3;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ ziguana ];
+    mainProgram = "edfbrowser";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 47d842460f08..ab18d99aefec 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26218,6 +26218,8 @@ with pkgs;
 
   dspam = callPackage ../servers/mail/dspam { };
 
+  edfbrowser = qt5.callPackage ../applications/misc/edfbrowser { };
+
   engelsystem = callPackage ../servers/web-apps/engelsystem { php = php81; };
 
   envoy = pin-to-gcc12-if-gcc13 (callPackage ../servers/http/envoy {
