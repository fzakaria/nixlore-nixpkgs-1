From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hawkeye: init at 6.0.0
Date: Thu, 13 Feb 2025 09:09:24 +0000
Message-ID: <381686.patch.5d094105cd74@nixpkgs.nixlore.dev>
In-Reply-To: <381686@nixpkgs.nixlore.dev>
References: <381686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381686/commits/5d094105cd741e732f635d366c72b7f5253e0fd9
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/by-name/ha/hawkeye/package.nix | 32 +++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/ha/hawkeye/package.nix

diff --git a/pkgs/by-name/ha/hawkeye/package.nix b/pkgs/by-name/ha/hawkeye/package.nix
new file mode 100644
index 000000000000..36d883ccdc56
--- /dev/null
+++ b/pkgs/by-name/ha/hawkeye/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  rustPackages,
+  fetchFromGitHub,
+  pkg-config,
+}:
+
+rustPackages.rustPlatform.buildRustPackage rec {
+  pname = "hawkeye";
+  version = "6.0.0";
+
+  src = fetchFromGitHub {
+    owner = "korandoru";
+    repo = "hawkeye";
+    tag = "v${version}";
+    hash = "sha256-VfJWj9BwNVR7RVUW+CjFuaniyiEath1U0F/7QJcA3r4=";
+  };
+
+  cargoHash = "sha256-tTXoxWjcTtEcRcuSs0ewCN1VJYmTIKRgL3s7QSYt7sk=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  meta = {
+    homepage = "https://github.com/korandoro/hawkeye";
+    description = "Simple license header checker and formatter, in multiple distribution forms";
+    license = lib.licenses.asl20;
+    mainProgram = "hawkeye";
+    maintainers = with lib.maintainers; [ matthiasbeyer ];
+  };
+}
