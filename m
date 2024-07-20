From: "Raf Gemmail" <rafiq@dreamthought.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] matrix-brandy: init at 1.23.2
Date: Sat, 20 Jul 2024 09:58:13 +0000
Message-ID: <328629.patch.ddf63b1c6088@nixpkgs.nixlore.dev>
In-Reply-To: <328629@nixpkgs.nixlore.dev>
References: <328629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328629/commits/ddf63b1c608881f9ca18f12f09ebf8f7dd8094a4
X-GitHub-Login: fiq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/matrix-brandy/package.nix | 36 +++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/ma/matrix-brandy/package.nix

diff --git a/pkgs/by-name/ma/matrix-brandy/package.nix b/pkgs/by-name/ma/matrix-brandy/package.nix
new file mode 100644
index 000000000000..55162d696e1d
--- /dev/null
+++ b/pkgs/by-name/ma/matrix-brandy/package.nix
@@ -0,0 +1,36 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, SDL
+}:
+
+stdenv.mkDerivation rec {
+  pname = "matrix-brandy";
+  version = "1.23.2";
+
+  src = fetchFromGitHub {
+    owner = "stardot";
+    repo = "MatrixBrandy";
+    rev = "V${version}";
+    hash = "sha256-alyg4AQ1nSISk3NwniTurRVWeUp1q/SQjK2loek8bfI=";
+  };
+
+  buildInputs = [
+    SDL
+  ];
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp brandy $out/bin
+  '';
+
+  meta = with lib; {
+    homepage = "http://brandy.matrixnetwork.co.uk/";
+    description = "Matrix Brandy BASIC VI for Linux, Windows, MacOSX";
+    mainProgram = "brandy";
+    license = licenses.gpl2Plus;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ fiq ];
+  };
+}
+
