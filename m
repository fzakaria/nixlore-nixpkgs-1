From: "xosnrdev" <successxodev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] cargonode: init at 0.1.2
Date: Wed, 04 Dec 2024 03:53:07 +0000
Message-ID: <361643.patch.7bd66051d588@nixpkgs.nixlore.dev>
In-Reply-To: <361643@nixpkgs.nixlore.dev>
References: <361643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361643/commits/7bd66051d588ec5f188a07ecda0f7cdb55768437
X-GitHub-Login: xosnrdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add cargonode, a unified tooling for Node.js.
---
 pkgs/by-name/ca/cargonode/package.nix | 42 +++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/ca/cargonode/package.nix

diff --git a/pkgs/by-name/ca/cargonode/package.nix b/pkgs/by-name/ca/cargonode/package.nix
new file mode 100644
index 000000000000..6b02d66f6ba7
--- /dev/null
+++ b/pkgs/by-name/ca/cargonode/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  bzip2,
+  git,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "cargonode";
+  version = "0.1.2";
+
+  src = fetchFromGitHub {
+    owner = "xosnrdev";
+    repo = "cargonode";
+    rev = "refs/tags/${version}";
+    hash = "sha256-xzBLuQRyKmd9k0sbBFV5amtFWwKqXR0CEsRv8SHiJcQ=";
+  };
+
+  cargoHash = "sha256-v+Fs2VJrpnIOk9nPRanYYChlR7WOfkXF1kbYOKjOUYc=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  nativeCheckInputs = [
+    git
+  ];
+
+  meta = with lib; {
+    description = "Unified tooling for Node.js";
+    mainProgram = "cargonode";
+    homepage = "https://github.com/xosnrdev/cargonode";
+    changelog = "https://github.com/xosnrdev/cargonode/blob/${version}/CHANGELOG.md";
+    license = with licenses; [
+      asl20 # or
+      mit
+    ];
+    maintainers = with maintainers; [ xosnrdev ];
+  };
+}
