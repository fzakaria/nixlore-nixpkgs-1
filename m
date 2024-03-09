From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] lightly-plasma: init at 0-unstable-2022-08-27
Date: Sat, 09 Mar 2024 14:23:02 +0000
Message-ID: <294507.patch.0a6b062e93b3@nixpkgs.nixlore.dev>
In-Reply-To: <294507@nixpkgs.nixlore.dev>
References: <294507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294507/commits/0a6b062e93b3893db1ec4a00ad52072e70efa157
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lightly-plasma/package.nix | 41 ++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/li/lightly-plasma/package.nix

diff --git a/pkgs/by-name/li/lightly-plasma/package.nix b/pkgs/by-name/li/lightly-plasma/package.nix
new file mode 100644
index 000000000000..1bce113eb69b
--- /dev/null
+++ b/pkgs/by-name/li/lightly-plasma/package.nix
@@ -0,0 +1,41 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+}:
+
+stdenv.mkDerivation {
+  pname = "lightly-plasma";
+  version = "0-unstable-2022-08-27";
+
+  src = fetchFromGitHub {
+    owner = "doncsugar";
+    repo = "lightly-plasma";
+    rev = "475c1d4f00b785a117abe0d9cfca2b2c78fdd968";
+    hash = "sha256-4MVFW0orTr1XWdEtsD2Uw/cWUkmCPxin3gS4mscvz/E=";
+  };
+
+  buildPhase = ''
+    runHook preBuild
+
+    bash genThemes.sh
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/share/plasma/desktoptheme"
+    cp -r output/* "$out/share/plasma/desktoptheme"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "A Plasma Style for the Lightly Application Style ";
+    homepage = "https://www.pling.com/p/1879921";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ hacker1024 ];
+  };
+}
+
