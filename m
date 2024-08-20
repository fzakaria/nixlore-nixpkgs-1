From: "hellodword" <46193371+hellodword@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lxgw-fusionkai: init at 24.134
Date: Tue, 20 Aug 2024 01:06:28 +0000
Message-ID: <335959.patch.4c69704fadc2@nixpkgs.nixlore.dev>
In-Reply-To: <335959@nixpkgs.nixlore.dev>
References: <335959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335959/commits/4c69704fadc2cbbdd7bb27127244c9d29d6b07ec
X-GitHub-Login: hellodword
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lx/lxgw-fusionkai/package.nix | 33 ++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/lx/lxgw-fusionkai/package.nix

diff --git a/pkgs/by-name/lx/lxgw-fusionkai/package.nix b/pkgs/by-name/lx/lxgw-fusionkai/package.nix
new file mode 100644
index 000000000000..99c7a8e3e37f
--- /dev/null
+++ b/pkgs/by-name/lx/lxgw-fusionkai/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  fetchFromGitHub,
+  stdenvNoCC,
+}:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "lxgw-fusionkai";
+  version = "24.134";
+
+  src = fetchFromGitHub {
+    owner = "lxgw";
+    repo = "FusionKai";
+    rev = "v${version}";
+    hash = "sha256-pEISoFEsv8SJOGa2ud/nV1yvl8T9kakfKENu3mfYA5A=";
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
+    homepage = "https://github.com/lxgw/FusionKai";
+    description = "Simplified Chinese font derived from LXGW WenKai GB, iansui and Klee One";
+    license = licenses.ofl;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ hellodword ];
+  };
+}
