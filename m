From: "Aldwin Vlasblom" <aldwin@avaq.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qwalkingpad: init at 0.1-git.556bca7
Date: Thu, 15 Feb 2024 11:45:55 +0000
Message-ID: <289023.patch.061831c67a31@nixpkgs.nixlore.dev>
In-Reply-To: <289023@nixpkgs.nixlore.dev>
References: <289023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289023/commits/061831c67a31828f9c4d0a2884a4fceef2122b60
X-GitHub-Login: Avaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/misc/qwalkingpad/default.nix | 36 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/applications/misc/qwalkingpad/default.nix

diff --git a/pkgs/applications/misc/qwalkingpad/default.nix b/pkgs/applications/misc/qwalkingpad/default.nix
new file mode 100644
index 000000000000..8f12ea448dc6
--- /dev/null
+++ b/pkgs/applications/misc/qwalkingpad/default.nix
@@ -0,0 +1,36 @@
+{ stdenv
+, lib
+, qtbase
+, qtconnectivity
+, wrapQtAppsHook
+, fetchFromGitHub
+, cmake
+}:
+
+stdenv.mkDerivation rec {
+  pname = "qwalkingpad";
+  version = "0.1-git.556bca7";
+
+  src = fetchFromGitHub {
+    owner = "DorianRudolph";
+    repo = "QWalkingPad";
+    rev = "556bca7e610c863aab33f9b8d66f98b574272fac";
+    sha256 = "neMr94MyVrnKs+W2jh3YqBw/7tCa58hk14df/w/aDRg=";
+    fetchSubmodules = true;
+  };
+
+  buildInputs = [ qtbase qtconnectivity ];
+  nativeBuildInputs = [ cmake wrapQtAppsHook ];
+
+  installPhase = ''
+    install -D /build/source/build/qwalkinkpad2 "$out/bin/qwalkingpad"
+  '';
+
+  meta = with lib; {
+    description = "Desktop Application for the Kingsmith WalkingPad";
+    homepage = "https://github.com/DorianRudolph/QWalkingPad";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ avaq ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index caaeccf78133..b2e5932d36f9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -38013,6 +38013,8 @@ with pkgs;
 
   quantumminigolf = callPackage ../games/quantumminigolf { };
 
+  qwalkingpad = qt6.callPackage ../applications/misc/qwalkingpad { };
+
   r2mod_cli = callPackage ../games/r2mod_cli { };
 
   r2modman = callPackage ../games/r2modman { };
