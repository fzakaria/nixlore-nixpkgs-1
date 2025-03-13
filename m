From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] sowing: init at 1.1.26.12
Date: Thu, 13 Mar 2025 23:12:03 +0000
Message-ID: <389678.patch.05f78eb58530@nixpkgs.nixlore.dev>
In-Reply-To: <389678@nixpkgs.nixlore.dev>
References: <389678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389678/commits/05f78eb5853059125594d9f3655c8458ef0ddd8b
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sowing/package.nix | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)
 create mode 100644 pkgs/by-name/so/sowing/package.nix

diff --git a/pkgs/by-name/so/sowing/package.nix b/pkgs/by-name/so/sowing/package.nix
new file mode 100644
index 000000000000..a81fc9fdc654
--- /dev/null
+++ b/pkgs/by-name/so/sowing/package.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  stdenv,
+  fetchFromBitbucket,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "sowing";
+  version = "1.1.26.12";
+
+  src = fetchFromBitbucket {
+    owner = "petsc";
+    repo = "pkg-sowing";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-ol0xNAnL7ULU1CiGCFZrV37IAV4z1bcWa0f+tuMhQC8=";
+  };
+
+  meta = {
+    description = "Tools for documenting and improving portability";
+    homepage = "https://wgropp.cs.illinois.edu/projects/software/sowing/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ qbisi ];
+    platforms = lib.platforms.unix;
+  };
+})
