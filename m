From: "ziguana" <git@ziguana.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] brainflow: init at 5.11.0
Date: Wed, 03 Jan 2024 04:30:43 +0000
Message-ID: <278412.patch.abd2b214bbf6@nixpkgs.nixlore.dev>
In-Reply-To: <278412@nixpkgs.nixlore.dev>
References: <278412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278412/commits/abd2b214bbf6a7c8729db115cc27496b76c70a5f
X-GitHub-Login: Jingles52
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/brainflow/package.nix | 38 +++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/br/brainflow/package.nix

diff --git a/pkgs/by-name/br/brainflow/package.nix b/pkgs/by-name/br/brainflow/package.nix
new file mode 100644
index 000000000000..3d0c69ba6732
--- /dev/null
+++ b/pkgs/by-name/br/brainflow/package.nix
@@ -0,0 +1,38 @@
+{ lib, stdenv, fetchFromGitHub, cmake }:
+
+stdenv.mkDerivation rec {
+  pname = "brainflow";
+  version = "5.11.0";
+
+  src = fetchFromGitHub {
+    owner = "brainflow-dev";
+    repo = "brainflow";
+    rev = version;
+    hash = "sha256-mV/8mEAMsc1VyFmNinX4KUHswuspZL0l0iZCGULdXB8=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  postPatch = ''
+    for file in \
+      "cpp_package/build.cmake" \
+      "src/ml/build.cmake" \
+      "src/board_controller/openbci/ganglion_bglib/build.cmake" \
+      "src/utils/bluetooth/build.cmake" \
+      "src/board_controller/build.cmake" \
+      "src/board_controller/neuromd/brainbit_bglib/build.cmake" \
+      "src/board_controller/muse/muse_bglib/build.cmake" \
+      "src/data_handler/build.cmake"; do
+        substituteInPlace "$file" \
+          --replace-fail "DESTINATION inc" "DESTINATION include"
+    done
+  '';
+
+  meta = with lib; {
+    description = "Obtain, parse and analyze EEG, EMG, ECG and other kinds of data from biosensors";
+    homepage = "https://brainflow.org/";
+    license = licenses.mit;
+    maintainers = with maintainers; [ ziguana ];
+    platforms = platforms.linux;
+  };
+}
