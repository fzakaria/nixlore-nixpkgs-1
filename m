From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 036/100] nixos-test-driver: fix version in pyproject.toml
Date: Sat, 12 Dec 2026 15:19:48 +0000
Message-ID: <601400.patch.e85d0cda61bd@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/e85d0cda61bd1bbf58518a39ae19259fa2bf974d
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212151948.q1tBnUR0PayVNU7SUdXNfFA7uoC2-F-EXZeBzPIJEO0@z>

---
 nixos/lib/test-driver/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/lib/test-driver/default.nix b/nixos/lib/test-driver/default.nix
index 19f988ba87b4..ab4c5dba0294 100644
--- a/nixos/lib/test-driver/default.nix
+++ b/nixos/lib/test-driver/default.nix
@@ -10,6 +10,7 @@
   junit-xml,
   ptpython,
   pydantic,
+  pyprojectVersionPatchHook,
   pytest,
   python,
   ovmfvartool,
@@ -39,6 +40,10 @@ buildPythonApplication {
 
   src = ./src;
 
+  nativeBuildInputs = [
+    pyprojectVersionPatchHook
+  ];
+
   build-system = [
     setuptools
   ];
