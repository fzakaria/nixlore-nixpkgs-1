From: "chikoyeat" <manavrj.07@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/17] added miniforge
Date: Thu, 26 Dec 2024 17:08:26 +0000
Message-ID: <368381.patch.63d2c3f52372@nixpkgs.nixlore.dev>
In-Reply-To: <368381@nixpkgs.nixlore.dev>
References: <368381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368381/commits/63d2c3f5237217bf684ae3b849281d4a0b87cb40
X-GitHub-Login: qxrein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/miniforge/default.nix      | 37 +++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/miniforge/default.nix

diff --git a/pkgs/development/python-modules/miniforge/default.nix b/pkgs/development/python-modules/miniforge/default.nix
new file mode 100644
index 000000000000..448028375bc7
--- /dev/null
+++ b/pkgs/development/python-modules/miniforge/default.nix
@@ -0,0 +1,37 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, python3
+, conda
+}:
+
+stdenv.mkDerivation rec {
+  pname = "miniforge";
+  version = "24.11.0-0";
+
+  src = fetchFromGitHub {
+    owner = "conda-forge";
+    repo = "miniforge";
+    rev = version;
+    sha256 = "sha256-Mtw0TI5LWv7aC2kCx7EStYXEUa9J3xTwUPpN/z9GvAQ=";  # Will be provided by nix-build error
+  };
+
+  buildInputs = [
+    python3
+    conda
+  ];
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp -r * $out/
+    ln -s $out/miniforge3/bin/conda $out/bin/miniforge-conda
+  '';
+
+  meta = with lib; {
+    description = "A conda-forge distribution with mamba 1.5.11";
+    homepage = "https://github.com/conda-forge/miniforge";
+    license = licenses.bsd3;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ ];  # Add your maintainer handle after PR to nixpkgs-maintainers
+  };
+}
