From: "Beaudan Brown" <beaudan.brown@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] luna-base: init at 1.0.0
Date: Mon, 02 Dec 2024 06:04:21 +0000
Message-ID: <360984.patch.9a4e56a6bd01@nixpkgs.nixlore.dev>
In-Reply-To: <360984@nixpkgs.nixlore.dev>
References: <360984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360984/commits/9a4e56a6bd01b09e2fbca826f1c6629643327f3c
X-GitHub-Login: BeaudanBrown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/luna-base/package.nix | 53 +++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/lu/luna-base/package.nix

diff --git a/pkgs/by-name/lu/luna-base/package.nix b/pkgs/by-name/lu/luna-base/package.nix
new file mode 100644
index 000000000000..fee4ba1a9713
--- /dev/null
+++ b/pkgs/by-name/lu/luna-base/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  stdenv,
+  autoPatchelfHook,
+  fetchFromGitHub,
+  fftw,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "luna-base";
+  version = "1.0.0";
+  enableParallelBuilding = true;
+
+  src = fetchFromGitHub {
+    owner = "remnrem";
+    repo = "luna-base";
+    rev = "v${version}";
+    hash = "sha256-IWftBR1rU5yejdmngg6eFrLe/Pyfq/Qok/fq/cXyKX8=";
+  };
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+  ];
+
+  buildInputs = [
+    fftw
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 luna destrat behead tocol -t $out/bin
+    find . -name '*.h' -exec install -Dm644 {} $out/include/{} \;
+
+    # These do not have .h extensions
+    mkdir -p $out/include/stats
+    find stats/Eigen/ -maxdepth 1 -type f -exec cp {} $out/include/stats/Eigen/ \;
+
+    mkdir -p $out/lib
+    cp *.a *.so *.o $out/lib/
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Library supporting large-scale objective studies of sleep";
+    homepage = "https://zzz.bwh.harvard.edu/luna";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ beaudan ];
+    platforms = lib.platforms.linux;
+    mainProgram = "luna";
+  };
+}
