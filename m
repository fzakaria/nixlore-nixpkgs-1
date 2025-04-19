From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] redu: init at 0.2.12
Date: Sat, 19 Apr 2025 23:16:10 +0000
Message-ID: <400198.patch.56fd5e18831f@nixpkgs.nixlore.dev>
In-Reply-To: <400198@nixpkgs.nixlore.dev>
References: <400198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400198/commits/56fd5e18831f68960c73ff7039b87c59023f9001
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/redu/package.nix | 33 ++++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/re/redu/package.nix

diff --git a/pkgs/by-name/re/redu/package.nix b/pkgs/by-name/re/redu/package.nix
new file mode 100644
index 000000000000..5da1913d43a9
--- /dev/null
+++ b/pkgs/by-name/re/redu/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  fetchFromGitHub,
+  nix-update-script,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "redu";
+  version = "0.2.12";
+
+  src = fetchFromGitHub {
+    owner = "drdo";
+    repo = "redu";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-3DcBTpog5tWv2qdmhOlDLHFY77Cug6mCpDQEAtViw74=";
+  };
+
+  cargoHash = "sha256-Rp8y2tBnpzBVEoLP4fTMulIJpu1j2TpJNh5M9kjnuEo=";
+
+  env.RUSTC_BOOTSTRAP = 1;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "ncdu for your restic repo";
+    homepage = "https://github.com/drdo/redu";
+    changelog = "https://github.com/drdo/redu/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ alexfmpe ];
+    mainProgram = "redu";
+  };
+})
