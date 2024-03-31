From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] agda: Document with lib.fileset
Date: Sun, 31 Mar 2024 07:00:42 +0000
Message-ID: <300428.patch.3d895018dc0e@nixpkgs.nixlore.dev>
In-Reply-To: <300428@nixpkgs.nixlore.dev>
References: <300428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300428/commits/3d895018dc0e2fdf29f022d160fc068ed15e916d
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/agda.section.md | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/doc/languages-frameworks/agda.section.md b/doc/languages-frameworks/agda.section.md
index 33fffc60c8db..e28642265057 100644
--- a/doc/languages-frameworks/agda.section.md
+++ b/doc/languages-frameworks/agda.section.md
@@ -137,7 +137,11 @@ with (import nixpkgs {});
 agdaPackages.mkDerivation {
   version = "1.0";
   pname = "my-agda-lib";
-  src = ./.;
+  # lib.fileset prevents unnecessary rebuilds when default.nix changes
+  src = lib.fileset.toSource {
+    root = ./.;
+    fileset = lib.fileset.difference ./. ./default.nix;
+  };
   buildInputs = [
     agdaPackages.standard-library
   ];
