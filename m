From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] gz-msgs: init at 11.0.0
Date: Mon, 31 Mar 2025 01:13:45 +0000
Message-ID: <394757.patch.b203ba19af36@nixpkgs.nixlore.dev>
In-Reply-To: <394757@nixpkgs.nixlore.dev>
References: <394757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394757/commits/b203ba19af36ba2124766b011be1f5c69b042680
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gz/gz-msgs/package.nix | 56 +++++++++++++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/gz/gz-msgs/package.nix

diff --git a/pkgs/by-name/gz/gz-msgs/package.nix b/pkgs/by-name/gz/gz-msgs/package.nix
new file mode 100644
index 000000000000..a3f6aa6466ed
--- /dev/null
+++ b/pkgs/by-name/gz/gz-msgs/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  nix-update-script,
+  cmake,
+  python3,
+  gz-cmake,
+  gz-math,
+  gz-tools,
+  gz-utils,
+  protobuf,
+  tinyxml-2,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gz-msgs";
+  version = "11.0.0";
+
+  src = fetchFromGitHub {
+    owner = "gazebosim";
+    repo = "gz-msgs";
+    rev = "gz-msgs${lib.head (lib.splitString "." finalAttrs.version)}_${finalAttrs.version}";
+    hash = "sha256-EGf8LJHq1YICUC5kvutJDyFIK7QnpiTjB8fxaOAOHyQ=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    python3
+  ];
+
+  buildInputs = [
+    gz-cmake
+    gz-math
+    gz-tools
+    gz-utils
+    protobuf
+    tinyxml-2
+  ];
+
+  strictDeps = true;
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Messages for Gazebo robot simulation";
+    homepage = "https://github.com/gazebosim/gz-msgs";
+    changelog = "https://github.com/gazebosim/gz-msgs/blob/${finalAttrs.src.rev}/Changelog.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ ShamrockLee ];
+    mainProgram = "gz-msgs";
+    platforms = lib.platforms.all;
+  };
+})
