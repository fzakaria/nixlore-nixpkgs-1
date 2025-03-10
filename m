From: "Sandeep Patel" <96694484+sandptel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xrescat: init at 1.0
Date: Mon, 10 Mar 2025 09:41:06 +0000
Message-ID: <388647.patch.793f9b4cd011@nixpkgs.nixlore.dev>
In-Reply-To: <388647@nixpkgs.nixlore.dev>
References: <388647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388647/commits/793f9b4cd011f15a5d3dea5cdda9147fe66194f3
X-GitHub-Login: sandptel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xr/xrescat/package.nix | 49 +++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/xr/xrescat/package.nix

diff --git a/pkgs/by-name/xr/xrescat/package.nix b/pkgs/by-name/xr/xrescat/package.nix
new file mode 100644
index 000000000000..63a3c3d426ee
--- /dev/null
+++ b/pkgs/by-name/xr/xrescat/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  gnumake,
+  gcc,
+  gdb,
+  xorg,
+  SDL2,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "xrescat";
+  version = "1.0";
+
+  src = fetchFromGitHub {
+    owner = "regolith-linux";
+    repo = "xrescat";
+    rev = "e8e261441682244112b2020e2ad102768e6ba3fd";
+    sha256 = "0mMcoNNkaFO6O0F8HjIA8Q8MtfSHLeXY9cGkVd83Vls=";
+  };
+
+  buildInputs = [
+    gnumake
+    gcc
+    gdb
+    xorg.libX11.dev
+    SDL2.dev
+  ];
+
+  buildPhase = ''
+    make
+  '';
+
+  installPhase = ''
+    mkdir -p $out
+    make install DESTDIR=$out
+    cp -r $out/usr/* $out/
+  '';
+
+  meta = {
+    description = "Cat Xresources";
+    homepage = "https://github.com/regolith-linux/xrescat";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ sandptel ];
+    mainProgram = "xrescat";
+    platforms = lib.platforms.linux;
+  };
+}
