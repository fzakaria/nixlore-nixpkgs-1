From: "Danil Suetin" <suetin085@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] betterfox: init at 119.0
Date: Sat, 18 Nov 2023 20:08:44 +0000
Message-ID: <268357.patch.f0dbc9f3db0d@nixpkgs.nixlore.dev>
In-Reply-To: <268357@nixpkgs.nixlore.dev>
References: <268357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268357/commits/f0dbc9f3db0d410effd23f24abeae758b0054282
X-GitHub-Login: dani0854
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/betterfox/default.nix | 33 +++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/misc/betterfox/default.nix

diff --git a/pkgs/misc/betterfox/default.nix b/pkgs/misc/betterfox/default.nix
new file mode 100644
index 000000000000..c134c3798170
--- /dev/null
+++ b/pkgs/misc/betterfox/default.nix
@@ -0,0 +1,33 @@
+{ lib
+, stdenvNoCC
+, fetchFromGitHub
+}:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "betterfox";
+  version = "119.0";
+
+  src = fetchFromGitHub {
+    owner = "yokoffing";
+    repo = "Betterfox";
+    rev = version;
+    hash = "sha256-FX5y7fmxTcyB5aVb1IDOwhZPRB/VyqPaIVabMuiOrv8=";
+  };
+
+  dontPatch = true;
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    mkdir -p $out/share/betterfox
+    cp -r * $out/share/betterfox/
+  '';
+
+  meta = with lib; {
+    description = "Firefox speed, privacy, and security: a user.js template for configuration. Your favorite browser, but better.";
+    homepage = "https://github.com/yokoffing/Betterfox";
+    license = licenses.mit;
+    maintainers = with maintainers; [ dsuetin ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ac3858e4f485..b5da4eae83d5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3426,6 +3426,8 @@ with pkgs;
 
   betterdiscord-installer = callPackage ../tools/misc/betterdiscord-installer { };
 
+  betterfox = callPackage ../misc/betterfox { };
+
   binocle = callPackage ../applications/misc/binocle {
     inherit (darwin.apple_sdk.frameworks) AppKit CoreFoundation CoreGraphics CoreVideo Foundation Metal QuartzCore;
   };
