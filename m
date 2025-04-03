From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] docling-serve: add `withUI` boolean parameter
Date: Thu, 03 Apr 2025 11:31:13 +0000
Message-ID: <395732.patch.5cf67a73d860@nixpkgs.nixlore.dev>
In-Reply-To: <395732@nixpkgs.nixlore.dev>
References: <395732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395732/commits/5cf67a73d860a62b9f9d636633a03893759fa0b3
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/docling-serve/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/do/docling-serve/package.nix b/pkgs/by-name/do/docling-serve/package.nix
index df0fb39a4724..ff8e4514d60e 100644
--- a/pkgs/by-name/do/docling-serve/package.nix
+++ b/pkgs/by-name/do/docling-serve/package.nix
@@ -1,6 +1,10 @@
-{ python3Packages, nixosTests }:
+{
+  python3Packages,
+  nixosTests,
+  withUI ? false,
+}:
 
-(python3Packages.toPythonApplication python3Packages.docling-serve)
+(python3Packages.toPythonApplication (python3Packages.docling-serve.override { inherit withUI; }))
 // {
   passthru.tests = {
     docling-serve = nixosTests.docling-serve;
