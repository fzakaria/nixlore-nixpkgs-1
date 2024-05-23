From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] checkov: darwin is not supported
Date: Thu, 23 May 2024 07:47:52 +0000
Message-ID: <313905.patch.0411b99f79ea@nixpkgs.nixlore.dev>
In-Reply-To: <313905@nixpkgs.nixlore.dev>
References: <313905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313905/commits/0411b99f79ea1d3133292ccbd74ea6ea6d2adacf
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/analysis/checkov/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/analysis/checkov/default.nix b/pkgs/development/tools/analysis/checkov/default.nix
index 9cf0dc6653b4..ad78d8bf5dc9 100644
--- a/pkgs/development/tools/analysis/checkov/default.nix
+++ b/pkgs/development/tools/analysis/checkov/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   fetchFromGitHub,
   python3,
 }:
@@ -171,5 +172,6 @@ python3.pkgs.buildPythonApplication rec {
       anhdle14
       fab
     ];
+    broken = stdenv.isDarwin;
   };
 }
