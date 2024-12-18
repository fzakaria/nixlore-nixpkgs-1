From: "Luflosi" <luflosi@luflosi.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nik4: init at 1.8
Date: Wed, 18 Dec 2024 15:05:52 +0000
Message-ID: <366194.patch.f3ee67efe374@nixpkgs.nixlore.dev>
In-Reply-To: <366194@nixpkgs.nixlore.dev>
References: <366194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366194/commits/f3ee67efe3740c8417cd50fa0ecee017ee895c37
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nik4/package.nix | 38 ++++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/ni/nik4/package.nix

diff --git a/pkgs/by-name/ni/nik4/package.nix b/pkgs/by-name/ni/nik4/package.nix
new file mode 100644
index 000000000000..d712d1e96da7
--- /dev/null
+++ b/pkgs/by-name/ni/nik4/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  fetchFromGitHub,
+
+  python3Packages,
+}:
+
+python3Packages.buildPythonPackage rec {
+  pname = "nik4";
+  version = "1.8";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Zverik";
+    repo = "Nik4";
+    tag = "v${version}";
+    hash = "sha256-ICNy+H1N8YY/5P4gCX/laAn+G2JNQOKhvh4fsgcM0kM=";
+  };
+
+  build-system = with python3Packages; [ setuptools ];
+
+  dependencies = with python3Packages; [
+    pycairo
+    python-mapnik
+  ];
+
+  strictDeps = true;
+
+  meta = {
+    changelog = "https://github.com/Zverik/Nik4/releases/tag/v${version}";
+    description = "Mapnik to image export";
+    homepage = "https://github.com/Zverik/Nik4";
+    license = lib.licenses.wtfpl;
+    mainProgram = "nik4.py";
+    maintainers = lib.teams.geospatial.members ++ (with lib.maintainers; [ Luflosi ]);
+    platforms = lib.platforms.linux;
+  };
+}
