From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] dotnet: Document using lib.fileset
Date: Sun, 31 Mar 2024 07:00:41 +0000
Message-ID: <300428.patch.1243c3f3278a@nixpkgs.nixlore.dev>
In-Reply-To: <300428@nixpkgs.nixlore.dev>
References: <300428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300428/commits/1243c3f3278a1667715cf538267616c1dc4b3398
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/dotnet.section.md | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/doc/languages-frameworks/dotnet.section.md b/doc/languages-frameworks/dotnet.section.md
index a4e9d6cf9a6c..9dfc3313b428 100644
--- a/doc/languages-frameworks/dotnet.section.md
+++ b/doc/languages-frameworks/dotnet.section.md
@@ -139,7 +139,11 @@ in buildDotnetModule rec {
   pname = "someDotnetApplication";
   version = "0.1";
 
-  src = ./.;
+  # lib.fileset prevents unnecessary rebuilds when default.nix changes.
+  src = lib.fileset.toSource {
+    root = ./.;
+    fileset = lib.fileset.difference ./. ./default.nix;
+  };
 
   projectFile = "src/project.sln";
   # File generated with `nix-build -A package.passthru.fetch-deps`.
