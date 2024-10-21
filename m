From: "Francesco Carmelo Capria" <francesco@capria.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wired: init at 0.10.6
Date: Mon, 21 Oct 2024 15:52:20 +0000
Message-ID: <350270.patch.776970bb7d71@nixpkgs.nixlore.dev>
In-Reply-To: <350270@nixpkgs.nixlore.dev>
References: <350270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350270/commits/776970bb7d71c1567ff90b8de81b8c3d271a10bf
X-GitHub-Login: fccapria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wired/package.nix | 53 +++++++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/wi/wired/package.nix

diff --git a/pkgs/by-name/wi/wired/package.nix b/pkgs/by-name/wi/wired/package.nix
new file mode 100644
index 000000000000..c18c4462b16a
--- /dev/null
+++ b/pkgs/by-name/wi/wired/package.nix
@@ -0,0 +1,53 @@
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
+  pname = "wired";
+  version = "0.10.6";
+
+  src = fetchFromGitHub {
+    owner = "Toqozz";
+    repo = "wired-notify";
+    rev = "refs/tags/${version}";
+    hash = "sha256-AWIV/+vVwDZECZ4lFMSFyuyUKJc/gb72PiBJv6lbhnc=";
+  };
+
+  cargoHash = "sha256-gIDMD1jT6Wj5FCgbPURF0aayFBOq2mrZE1GZWQ3iYAA=";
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
+  postInstall = ''
+    mkdir -p $out/usr/lib/systemd/system
+    substitute ./wired.service $out/usr/lib/systemd/system/wired.service --replace /usr/bin/wired $out/bin/wired
+    install -Dm444 -t $out/etc/wired wired.ron wired_multilayout.ron
+  '';
+
+  meta = {
+    description = "Lightweight notification daemon written in Rust";
+    homepage = "https://github.com/Toqozz/wired-notify";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fccapria ];
+    badPlatforms = lib.platforms.darwin;
+    mainProgram = "wired";
+  };
+}
