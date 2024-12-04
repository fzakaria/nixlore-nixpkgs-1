From: "xosnrdev" <successxodev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] cargonode: init at 0.1.2
Date: Wed, 04 Dec 2024 02:15:17 +0000
Message-ID: <361628.patch.d014ec095957@nixpkgs.nixlore.dev>
In-Reply-To: <361628@nixpkgs.nixlore.dev>
References: <361628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361628/commits/d014ec0959576f2d432cd2a60a50af0a02c34c6d
X-GitHub-Login: xosnrdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add cargonode, a unified tooling for Node.js. This package provides tooling
to manage Node.js projects using Cargo-like commands.
---
 pkgs/by-name/ca/cargonode/package.nix | 38 +++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/ca/cargonode/package.nix

diff --git a/pkgs/by-name/ca/cargonode/package.nix b/pkgs/by-name/ca/cargonode/package.nix
new file mode 100644
index 000000000000..a32ae4e358a5
--- /dev/null
+++ b/pkgs/by-name/ca/cargonode/package.nix
@@ -0,0 +1,38 @@
+{ lib
+, rustPlatform
+, fetchFromGitHub
+, pkg-config
+, bzip2
+, git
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
+    license = with licenses; [ asl20 /* or */ mit ];
+    maintainers = with maintainers; [ xosnrdev ];
+  };
+}
