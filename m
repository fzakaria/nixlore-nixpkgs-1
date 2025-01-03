From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zfs-replicate: fix typo in comment
Date: Fri, 03 Jan 2025 07:37:07 +0000
Message-ID: <370524.patch.f23381a2ee32@nixpkgs.nixlore.dev>
In-Reply-To: <370524@nixpkgs.nixlore.dev>
References: <370524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370524/commits/f23381a2ee322543203e928da6053a7c3eda44e1
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zf/zfs-replicate/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/zf/zfs-replicate/package.nix b/pkgs/by-name/zf/zfs-replicate/package.nix
index ab110b740786..130d6e813c04 100644
--- a/pkgs/by-name/zf/zfs-replicate/package.nix
+++ b/pkgs/by-name/zf/zfs-replicate/package.nix
@@ -19,7 +19,7 @@ python3Packages.buildPythonApplication rec {
   };
 
   # For compression to work, both local and remote systems must have lz4 installed.
-  # This hard codes the path to the lz4 when running it on the local system.
+  # This hard codes the path to the lz4 binary when running it on the local system.
   postPatch = ''
     substituteInPlace zfs/replicate/compress/command.py \
       --replace-fail \
@@ -37,9 +37,9 @@ python3Packages.buildPythonApplication rec {
   ];
 
   nativeCheckInputs = with python3Packages; [
-    pytestCheckHook
     hypothesis
     pytest-cov-stub
+    pytestCheckHook
   ];
 
   doCheck = true;
