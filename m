From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.menhir:_20231231_=E2=86=92_20240715?=
Date: Tue, 27 Aug 2024 05:35:15 +0000
Message-ID: <337637.patch.e6860777339e@nixpkgs.nixlore.dev>
In-Reply-To: <337637@nixpkgs.nixlore.dev>
References: <337637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337637/commits/e6860777339e09440ed7280c6e2e9eae566ee125
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/menhir/lib.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/menhir/lib.nix b/pkgs/development/ocaml-modules/menhir/lib.nix
index a10a1e027733..27af2c1b5200 100644
--- a/pkgs/development/ocaml-modules/menhir/lib.nix
+++ b/pkgs/development/ocaml-modules/menhir/lib.nix
@@ -1,8 +1,14 @@
-{ lib, buildDunePackage, coqPackages, version ? "20231231" }:
+{ lib
+, buildDunePackage
+, ocaml
+, coqPackages
+, version ? if lib.versionAtLeast ocaml.version "4.08" then "20240715" else "20231231"
+}:
 
 let fetched = coqPackages.metaFetch ({
     release."20231231".sha256 = "sha256-veB0ORHp6jdRwCyDDAfc7a7ov8sOeHUmiELdOFf/QYk=";
-    releaseRev = v: "v${v}";
+    release."20240715".sha256 = "sha256-9CSxAIm0aEXkwF+aj8u/bqLG30y5eDNz65EnohJPjzI=";
+    releaseRev = v: "${v}";
     location = { domain = "gitlab.inria.fr"; owner = "fpottier"; repo = "menhir"; };
   }) version;
 in
