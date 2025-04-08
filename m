From: "bricked" <git@bricked.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hanken-grotesk: init at 0-unstable-2024-01-30
Date: Tue, 08 Apr 2025 20:47:01 +0000
Message-ID: <397215.patch.a6290d3e232e@nixpkgs.nixlore.dev>
In-Reply-To: <397215@nixpkgs.nixlore.dev>
References: <397215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397215/commits/a6290d3e232e2c88e2ba356ac2bddf6042451ef9
X-GitHub-Login: bricked-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: emaryn <197520219+emaryn@users.noreply.github.com>
---
 pkgs/by-name/ha/hanken-grotesk/package.nix | 36 ++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/ha/hanken-grotesk/package.nix

diff --git a/pkgs/by-name/ha/hanken-grotesk/package.nix b/pkgs/by-name/ha/hanken-grotesk/package.nix
new file mode 100644
index 000000000000..0d48b0313d61
--- /dev/null
+++ b/pkgs/by-name/ha/hanken-grotesk/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "hanken-grotesk";
+  version = "0-unstable-2024-01-30";
+
+  src = fetchFromGitHub {
+    owner = "marcologous";
+    repo = "hanken-grotesk";
+    rev = "1ab416e82130b2d3ddb7710abf7ceabf07156a13";
+    hash = "sha256-CgxqC+4QrjdsB7VdAMneP8ND9AsWPVI8d8UOn4kytxs=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir --parents $out/share/fonts
+    cp --recursive fonts/ttf $out/share/fonts/truetype
+    cp --recursive fonts/variable $out/share/fonts/variable
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Hanken Grotesk typeface";
+    longDescription = "Hanken Grotesk is a sans serif typeface inspired by the classic grotesques.";
+    homepage = "https://github.com/marcologous/hanken-grotesk";
+    license = lib.licenses.ofl;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ bricked ];
+  };
+}
