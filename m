From: "binarycat" <binarycat@envs.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] chadwm: init at unstable-2024-02-14
Date: Thu, 22 Feb 2024 01:18:14 +0000
Message-ID: <290526.patch.f5047f2d4484@nixpkgs.nixlore.dev>
In-Reply-To: <290526@nixpkgs.nixlore.dev>
References: <290526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290526/commits/f5047f2d448454b1a8bc9c2ed12e3565c96172f7
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chadwm/package.nix | 42 ++++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/ch/chadwm/package.nix

diff --git a/pkgs/by-name/ch/chadwm/package.nix b/pkgs/by-name/ch/chadwm/package.nix
new file mode 100644
index 000000000000..0f84d69739a3
--- /dev/null
+++ b/pkgs/by-name/ch/chadwm/package.nix
@@ -0,0 +1,42 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, xorg
+, imlib2
+, picom
+, feh
+, acpi
+, rofi
+}:
+
+stdenv.mkDerivation {
+  name = "chadwm";
+  version = "unstable-2024-02-14";
+  src = fetchFromGitHub {
+    owner = "siduck";
+    repo = "chadwm";
+    rev = "566de97abf2c06a18abec7c776a9d2d2edd12055";
+    hash = "sha256-WX1vsbivOCEduAmTfXNTEKzNHQuh62LVkr5SmYrfte0=";
+  };
+  buildInputs = [
+    imlib2
+    picom
+    feh
+    acpi
+    rofi
+    xorg.libX11
+    xorg.libXft
+    xorg.libXinerama
+    xorg.xsetroot
+  ];
+  makeFlags = [ "PREFIX=$(out)" ];
+  preBuild = "cd chadwm";
+
+    meta = with lib; {
+    homepage = "https://github.com/siduck/chadwm";
+    description = "Dwm fork that is amazingly efficient";
+    license = licenses.mit;
+    maintainers = with maintainers; [ binarycat ];
+    platforms = platforms.linux;
+  };
+}
