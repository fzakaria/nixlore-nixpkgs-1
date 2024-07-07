From: "tahanonu" <tochipreciousahan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mybbscan: init at 3.2.0
Date: Sun, 07 Jul 2024 06:10:09 +0000
Message-ID: <325187.patch.def4dee7a5c4@nixpkgs.nixlore.dev>
In-Reply-To: <325187@nixpkgs.nixlore.dev>
References: <325187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325187/commits/def4dee7a5c44597de27b73a47207a926d293b19
X-GitHub-Login: Tochiaha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release: https://github.com/0xB9/MyBBscan/releases/tag/v3.2.0
---
 pkgs/by-name/my/mybbscan/package.nix | 46 ++++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100755 pkgs/by-name/my/mybbscan/package.nix

diff --git a/pkgs/by-name/my/mybbscan/package.nix b/pkgs/by-name/my/mybbscan/package.nix
new file mode 100755
index 000000000000..c85d0d20bc68
--- /dev/null
+++ b/pkgs/by-name/my/mybbscan/package.nix
@@ -0,0 +1,46 @@
+{
+  fetchFromGitHub,
+  lib,
+  makeWrapper,
+  python3,
+  python3Packages,
+}:
+
+python3Packages.buildPythonPackage rec {
+  pname = "my-b-bscan";
+  version = "3.2.0";
+  pyproject = false;
+
+  src = fetchFromGitHub {
+    owner = "0xB9";
+    repo = "MyBBscan";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-cX1483JK+bejQWua9d7V3GDw6cPPvlnLX5w2XQjqMOQ=";
+  };
+
+  build-system = [ makeWrapper ];
+
+  dependencies = with python3Packages; [
+    huepy
+    requests
+  ];
+
+  installPhase = ''
+    mkdir -p $out/{bin,share/mybbscan}
+    cp -R * $out/share/mybbscan
+    makeWrapper ${python3.interpreter} $out/bin/mybbscan \
+      --set PYTHONPATH "$PYTHONPATH:$out/share/mybbscan/scan.py" \
+      --add-flags "$out/share/mybbscan/scan.py"
+  '';
+
+  meta = {
+    description = "Scans plugins directory for possible vulnerable plugins";
+    homepage = "https://github.com/0xB9/MyBBscan";
+    # https://github.com/0xB9/MyBBscan/issues/12
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ tochiaha ];
+    mainProgram = "mybbscan";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    platforms = lib.platforms.all;
+  };
+}
