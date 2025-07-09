From: "goyalyashpal" <yashpalgoyal1304@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/16] theia: init at 1.63.2
Date: Wed, 09 Jul 2025 06:42:48 +0000
Message-ID: <423710.patch.51996db0d8a7@nixpkgs.nixlore.dev>
In-Reply-To: <423710@nixpkgs.nixlore.dev>
References: <423710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423710/commits/51996db0d8a74ca60cbebbe1f042d1006f1209d1
X-GitHub-Login: goyalyashpal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/theia/package.nix | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/th/theia/package.nix

diff --git a/pkgs/by-name/th/theia/package.nix b/pkgs/by-name/th/theia/package.nix
new file mode 100644
index 000000000000..e5113a5650df
--- /dev/null
+++ b/pkgs/by-name/th/theia/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "theia";
+  version = "1.63.2";
+
+  src = fetchFromGitHub {
+    owner = "eclipse-theia";
+    repo = "theia";
+    rev = "v${version}";
+    hash = "sha256-XMI+QsxXdrNSU+zJe+lOfYGkTimYiUJszYVE/sKfVHk=";
+  };
+
+  meta = {
+    description = "Eclipse Theia is a cloud & desktop IDE framework implemented in TypeScript";
+    homepage = "https://github.com/eclipse-theia/theia";
+    changelog = "https://github.com/eclipse-theia/theia/blob/${src.rev}/CHANGELOG.md";
+    license = with lib.licenses; [ mit gpl2Only epl20 ];
+    maintainers = with lib.maintainers; [ ];
+    mainProgram = "theia";
+    platforms = lib.platforms.all;
+  };
+}
