From: "Siddhartha Sahu" <dev@sdht.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] kuzu: init at 0.9.0
Date: Tue, 04 Mar 2025 00:21:03 +0000
Message-ID: <386879.patch.0e636411317e@nixpkgs.nixlore.dev>
In-Reply-To: <386879@nixpkgs.nixlore.dev>
References: <386879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386879/commits/0e636411317eeb31627ee3e6e7d7813f47522098
X-GitHub-Login: sdht0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kuzu/package.nix | 42 ++++++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/ku/kuzu/package.nix

diff --git a/pkgs/by-name/ku/kuzu/package.nix b/pkgs/by-name/ku/kuzu/package.nix
new file mode 100644
index 000000000000..93ea75c402c8
--- /dev/null
+++ b/pkgs/by-name/ku/kuzu/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  stdenv,
+  cmake,
+  ninja,
+  python3,
+  fetchFromGitHub,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "kuzu";
+  version = "0.9.0";
+
+  src = fetchFromGitHub {
+    owner = "kuzudb";
+    repo = "kuzu";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-3B2E51PluPKl0OucmTPZYEa9BzYoU0Y8G1PQY86ynFA=";
+  };
+
+  outputs = [
+    "out"
+    "lib"
+    "dev"
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    python3
+  ];
+
+  meta = {
+    changelog = "https://github.com/kuzudb/kuzu/releases/tag/v${finalAttrs.version}";
+    description = "Embeddable property graph database management system";
+    homepage = "https://kuzudb.com/";
+    license = lib.licenses.mit;
+    mainProgram = "kuzu";
+    maintainers = with lib.maintainers; [ sdht0 ];
+    platforms = lib.platforms.all;
+  };
+})
