From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] searxng: add `nixosTests`
Date: Wed, 19 Jun 2024 04:46:50 +0000
Message-ID: <320935.patch.7e1f057a06b5@nixpkgs.nixlore.dev>
In-Reply-To: <320935@nixpkgs.nixlore.dev>
References: <320935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320935/commits/7e1f057a06b572fd3167dd7d8f6ab340a9432285
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/searxng/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/se/searxng/package.nix b/pkgs/by-name/se/searxng/package.nix
index 3c29106f3e27..4270088a5d29 100644
--- a/pkgs/by-name/se/searxng/package.nix
+++ b/pkgs/by-name/se/searxng/package.nix
@@ -2,6 +2,7 @@
   lib,
   python3,
   fetchFromGitHub,
+  nixosTests
 }:
 
 python3.pkgs.toPythonModule (
@@ -76,6 +77,12 @@ python3.pkgs.toPythonModule (
       cp searx/limiter.toml $out/${python3.sitePackages}/searx/limiter.toml
     '';
 
+    passthru = {
+      tests = {
+        searxng = nixosTests.searx;
+      };
+    };
+
     meta = with lib; {
       homepage = "https://github.com/searxng/searxng";
       description = "Fork of Searx, a privacy-respecting, hackable metasearch engine";
