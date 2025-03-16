From: "usertam" <code@usertam.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] poselib: init at 2.0.4
Date: Sun, 16 Mar 2025 15:28:11 +0000
Message-ID: <390412.patch.44698b1e0366@nixpkgs.nixlore.dev>
In-Reply-To: <390412@nixpkgs.nixlore.dev>
References: <390412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390412/commits/44698b1e0366e797af63e5ff5f050397defc1ba0
X-GitHub-Login: usertam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/poselib/package.nix | 42 +++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/po/poselib/package.nix

diff --git a/pkgs/by-name/po/poselib/package.nix b/pkgs/by-name/po/poselib/package.nix
new file mode 100644
index 000000000000..8d1a578ebd7b
--- /dev/null
+++ b/pkgs/by-name/po/poselib/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  gitUpdater,
+  cmake,
+  eigen,
+  pkg-config,
+}:
+
+stdenv.mkDerivation (final: {
+  pname = "poselib";
+  version = "2.0.4";
+
+  src = fetchFromGitHub {
+    owner = "PoseLib";
+    repo = "PoseLib";
+    rev = "v${final.version}";
+    hash = "sha256-5cd0k53kqggJCzz3ajPcUeBIi5KuvBUG7SQKsHBWIdU=";
+  };
+
+  buildInputs = [ eigen ];
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  enableParallelBuilding = true;
+  enableParallelInstalling = true;
+
+  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
+
+  meta = with lib; {
+    description = "A collection of minimal solvers for camera pose estimation";
+    homepage = "https://github.com/PoseLib/PoseLib";
+    changelog = "https://github.com/PoseLib/PoseLib/releases/tag/v${final.version}";
+    license = licenses.bsd3;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ usertam ];
+  };
+})
