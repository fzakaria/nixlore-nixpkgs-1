From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-editor: init at 0.3.0
Date: Fri, 06 Sep 2024 09:09:52 +0000
Message-ID: <340033.patch.b89805566dde@nixpkgs.nixlore.dev>
In-Reply-To: <340033@nixpkgs.nixlore.dev>
References: <340033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340033/commits/b89805566dde5084a10bb7913c5175e6cf04f74d
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nix-editor/package.nix | 33 ++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/ni/nix-editor/package.nix

diff --git a/pkgs/by-name/ni/nix-editor/package.nix b/pkgs/by-name/ni/nix-editor/package.nix
new file mode 100644
index 000000000000..629e49e1245b
--- /dev/null
+++ b/pkgs/by-name/ni/nix-editor/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  rustPlatform,
+  darwin,
+}:
+
+rustPlatform.buildRustPackage {
+  pname = "nix-editor";
+  version = "0.3.0-unstable-2023-12-20";
+
+  src = fetchFromGitHub {
+    owner = "snowfallorg";
+    repo = "nix-editor";
+    rev = "b5017f8d61753ce6a3a1a2aa7e474d59146a8ae3";
+    hash = "sha256-Ne9NG7x45a8aJyAN+yYWbr/6mQHBVVkwZZ72EZHHRqw=";
+  };
+
+  cargoHash = "sha256-ZWSLW+mFT+Qls2GeVPamispL8ObieXT4tDc1Go5cjL4=";
+
+  buildInputs = lib.optionals stdenv.isDarwin [ darwin.Security ];
+
+  meta = with lib; {
+    description = "CLI program to modify NixOS configuration files";
+    mainProgram = "nix-editor";
+    homepage = "https://github.com/snowfallorg/nix-editor";
+    license = [ licenses.mit ];
+    maintainers = with maintainers; [
+      hsjobeki
+    ];
+  };
+}
