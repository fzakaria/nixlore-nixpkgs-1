From: "haruki7049" <tontonkirikiri@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] efmt: init at 0.18.2
Date: Wed, 11 Sep 2024 03:17:00 +0000
Message-ID: <341138.patch.723e7d019f49@nixpkgs.nixlore.dev>
In-Reply-To: <341138@nixpkgs.nixlore.dev>
References: <341138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341138/commits/723e7d019f499354abd124081cfbd5b30e0ad672
X-GitHub-Login: haruki7049
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ef/efmt/package.nix | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/ef/efmt/package.nix

diff --git a/pkgs/by-name/ef/efmt/package.nix b/pkgs/by-name/ef/efmt/package.nix
new file mode 100644
index 000000000000..bf716cd8a772
--- /dev/null
+++ b/pkgs/by-name/ef/efmt/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "efmt";
+  version = "0.18.2";
+
+  src = fetchFromGitHub {
+    owner = "sile";
+    repo = "efmt";
+    rev = version;
+    hash = "sha256-sS6OqcVuRZXGjrTv5gYz3ECrHNOsu/1eN7Jqs9QRm3Q=";
+  };
+
+  cargoHash = "sha256-gcgKOgWdQwSFN9WMTJ/PBob+iuAqG+yTrSnbevM+csI=";
+
+  meta = {
+    description = "Erlang code formatter";
+    homepage = "https://github.com/sile/efmt";
+    license = with lib.licenses; [
+      asl20
+      mit
+    ];
+    maintainers = with lib.maintainers; [ haruki7049 ];
+    mainProgram = "efmt";
+  };
+}
