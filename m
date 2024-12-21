From: "kraanzu" <kraanzu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dooit-extras: add package
Date: Sat, 21 Dec 2024 10:36:41 +0000
Message-ID: <367067.patch.302f9d9b6f07@nixpkgs.nixlore.dev>
In-Reply-To: <367067@nixpkgs.nixlore.dev>
References: <367067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367067/commits/302f9d9b6f07da614c840fd1f22f156edc7825a1
X-GitHub-Login: kraanzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update pkgs/by-name/do/dooit-extras/package.nix

Co-authored-by: Austin Horstman <khaneliman12@gmail.com>

Update pkgs/by-name/do/dooit-extras/package.nix

Co-authored-by: Austin Horstman <khaneliman12@gmail.com>

Update pkgs/by-name/do/dooit-extras/package.nix

Co-authored-by: Austin Horstman <khaneliman12@gmail.com>

Update pkgs/by-name/do/dooit-extras/package.nix

Co-authored-by: Austin Horstman <khaneliman12@gmail.com>

Update pkgs/by-name/do/dooit-extras/package.nix

Co-authored-by: Austin Horstman <khaneliman12@gmail.com>
---
 pkgs/by-name/do/dooit-extras/package.nix | 41 ++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/do/dooit-extras/package.nix

diff --git a/pkgs/by-name/do/dooit-extras/package.nix b/pkgs/by-name/do/dooit-extras/package.nix
new file mode 100644
index 000000000000..ec68b74ba121
--- /dev/null
+++ b/pkgs/by-name/do/dooit-extras/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  fetchFromGitHub,
+  python311,
+  dooit,
+  nix-update-script,
+}:
+let
+  python3 = python311;
+in
+python3.pkgs.buildPythonPackage rec {
+  pname = "dooit-extras";
+  version = "0.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "dooit-org";
+    repo = "dooit-extras";
+    tag = "v${version}";
+    hash = "sha256-ZBzzH8k4oC3ovLF9+9rzzFZaDDoOvcbX5NCh1WBedK4=";
+  };
+
+  build-system = with python3.pkgs; [ poetry-core ];
+  buildInputs = [ dooit ];
+
+  # No tests available
+  doCheck = false;
+
+  passthru.updateScript = nix-update-script {
+  };
+
+  meta = with lib; {
+    description = "Extra Utilities for Dooit";
+    homepage = "https://github.com/dooit-org/dooit-extras";
+    changelog = "https://github.com/dooit-org/dooit-extras/blob/${src.tag}/CHANGELOG.md";
+    license = licenses.mit;
+    maintainers = with maintainers; [
+      kraanzu
+    ];
+  };
+}
