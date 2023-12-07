From: "thom-cameron" <136716995+thom-cameron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] river-bsp-layout: init at 1.1.1
Date: Thu, 07 Dec 2023 16:46:10 +0000
Message-ID: <272717.patch.d4e6b3970753@nixpkgs.nixlore.dev>
In-Reply-To: <272717@nixpkgs.nixlore.dev>
References: <272717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272717/commits/d4e6b3970753bfc8cf2ef85d6c31c9bb6fca7a74
X-GitHub-Login: thom-cameron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/river-bsp-layout/package.nix | 48 ++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/ri/river-bsp-layout/package.nix

diff --git a/pkgs/by-name/ri/river-bsp-layout/package.nix b/pkgs/by-name/ri/river-bsp-layout/package.nix
new file mode 100644
index 000000000000..e3f680f03339
--- /dev/null
+++ b/pkgs/by-name/ri/river-bsp-layout/package.nix
@@ -0,0 +1,48 @@
+{ 
+  lib
+  rustPlatform,
+  fetchFromGitHub,
+  installShellFiles,
+  stdenv,
+  darwin,
+  bottom,
+  testers,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "river-bsp-layout";
+  version = "1.1.1";
+
+  src = fetchFromGitHub {
+    owner = "areif-dev";
+    repo = pname;
+    rev = version;
+    hash = "sha256-2348939e0f23f1df61a71f139d58d1267b0de408455c4b8ea3db229421bf8631";
+  };
+
+  cargoHash = "sha256-cd1090816ed927703c0de800cef448b38662901946e6239ab3e81136e31d0fa9";
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
+    darwin.apple_sdk_11_0.frameworks.Foundation
+  ];
+
+  doCheck = false;
+
+  postInstall = ''
+  '';
+
+  passthru.tests.version = testers.testVersion {
+    package = river-bsp-layout;
+  };
+
+  meta = with lib; {
+    description = "Custom River layout manager that creates a Binary Space Partition / Grid layout using river-layout-toolkit";
+    homepage = "https://github.com/areif-dev/river-bsp-layout";
+    changelog = "https://github.com/areif-dev/river-bsp-layout/blob/${version}/CHANGELOG.md";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with maintainers; [ ];
+    mainProgram = "river-bsp-layout";
+  };
+}
