From: "Francesco Carmelo Capria" <francesco@capria.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] wired-notify: init at 0.10.6
Date: Mon, 21 Oct 2024 15:28:28 +0000
Message-ID: <350265.patch.2c405e82ad0e@nixpkgs.nixlore.dev>
In-Reply-To: <350265@nixpkgs.nixlore.dev>
References: <350265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350265/commits/2c405e82ad0e2a74464ebd143edf085b3f5cfaab
X-GitHub-Login: fccapria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wired-notify/package.nix | 48 ++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/wi/wired-notify/package.nix

diff --git a/pkgs/by-name/wi/wired-notify/package.nix b/pkgs/by-name/wi/wired-notify/package.nix
new file mode 100644
index 000000000000..2738429e0d5c
--- /dev/null
+++ b/pkgs/by-name/wi/wired-notify/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  pkg-config,
+  dbus,
+  pango,
+  cairo,
+  xorg,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "wired-notify";
+  version = "0.10.6";
+
+  src = fetchFromGitHub {
+    owner = "Toqozz";
+    repo = pname;
+    rev = version;
+    hash = "sha256-AWIV/+vVwDZECZ4lFMSFyuyUKJc/gb72PiBJv6lbhnc=";
+  };
+
+  cargoHash = "sha256-zTTXVjXRQ6zgm1+nLkRitm2WlvJZDDd9WF1dAAGseYo=";
+
+  strictDeps = true;
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [
+    dbus
+    pango
+    cairo
+    xorg.libXScrnSaver
+    xorg.libXcursor
+    xorg.libXrandr
+    xorg.libX11
+    xorg.libXi
+  ];
+
+  meta = with lib; {
+    description = "Lightweight notification daemon written in Rust";
+    homepage = "https://github.com/Toqozz/wired-notify";
+    license = licenses.mit;
+    maintainers = with maintainers; [ fccapria ];
+    platforms = platforms.all;
+    badPlatforms = platforms.darwin;
+    mainProgram = "wired";
+  };
+}
