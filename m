From: "dandedotdev" <contact@dande.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] yew-fmt: init at 0.5.3
Date: Mon, 10 Feb 2025 14:36:41 +0000
Message-ID: <380912.patch.ae7d0f89fa47@nixpkgs.nixlore.dev>
In-Reply-To: <380912@nixpkgs.nixlore.dev>
References: <380912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380912/commits/ae7d0f89fa4714b3e519937705dd2fea00c18f78
X-GitHub-Login: dandedotdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ye/yew-fmt/package.nix | 33 +++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/ye/yew-fmt/package.nix

diff --git a/pkgs/by-name/ye/yew-fmt/package.nix b/pkgs/by-name/ye/yew-fmt/package.nix
new file mode 100644
index 000000000000..6605936287e2
--- /dev/null
+++ b/pkgs/by-name/ye/yew-fmt/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  rustfmt,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "yew-fmt";
+  version = "0.5.3";
+
+  src = fetchFromGitHub {
+    owner = "its-the-shrimp";
+    repo = "yew-fmt";
+    tag = "v${version}";
+    hash = "sha256-Ck6WA6ROm8APTsgoxbVGUqoblc5awW+hmmzcy4ZFoBM=";
+  };
+
+  cargoHash = "sha256-Fp8MT1LJ1EpqwEZ+SpOomqZ7we47w2S5ExkB966Z3r0=";
+  nativeCheckInputs = [ rustfmt ];
+  passthru.updateScript = nix-update-script { };
+  useFetchCargoVendor = true;
+
+  meta = {
+    description = "Code formatter for the Yew framework";
+    mainProgram = "yew-fmt";
+    homepage = "https://github.com/its-the-shrimp/yew-fmt";
+    changelog = "https://github.com/its-the-shrimp/yew-fmt/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.dandedotdev ];
+  };
+}
