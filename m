From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cve-prioritizer: 1.8.0 -> 1.9.0
Date: Thu, 17 Apr 2025 19:52:37 +0000
Message-ID: <399561.patch.1107cd6ce2b7@nixpkgs.nixlore.dev>
In-Reply-To: <399561@nixpkgs.nixlore.dev>
References: <399561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399561/commits/1107cd6ce2b7b79536b73c16bb5915cbfd3ae8b4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/TURROKS/CVE_Prioritizer/compare/refs/tags/v1.8.0...refs/tags/v1.9.0

Changelog: https://github.com/TURROKS/CVE_Prioritizer/releases/tag/v1.9.0
---
 pkgs/by-name/cv/cve-prioritizer/package.nix | 20 ++------------------
 1 file changed, 2 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/cv/cve-prioritizer/package.nix b/pkgs/by-name/cv/cve-prioritizer/package.nix
index 705951a13d3c..dde4e6415855 100644
--- a/pkgs/by-name/cv/cve-prioritizer/package.nix
+++ b/pkgs/by-name/cv/cve-prioritizer/package.nix
@@ -1,37 +1,21 @@
 {
   lib,
   fetchFromGitHub,
-  fetchpatch,
   python3,
 }:
 
 python3.pkgs.buildPythonApplication rec {
   pname = "cve-prioritizer";
-  version = "1.8.0";
+  version = "1.9.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "TURROKS";
     repo = "CVE_Prioritizer";
     rev = "refs/tags/v${version}";
-    hash = "sha256-ade/gcRrdvVsp5F61ZndsNL3s3gq8TDk/dZvPc55S/8=";
+    hash = "sha256-FJN/AM4NFctMszzIBdvww7OtC7fimb++tbtRZ77ll5c=";
   };
 
-  patches = [
-    # Add script, https://github.com/TURROKS/CVE_Prioritizer/pull/33
-    (fetchpatch {
-      name = "add-script.patch";
-      url = "https://github.com/TURROKS/CVE_Prioritizer/commit/c29f2332cde7d79e0c9f34c0a1811611a8fb73c9.patch";
-      hash = "sha256-/hnS+YKO4zNGVGTG+KsugJH7Bt2OE8Q2F+7ZX+uhFlU=";
-    })
-  ];
-
-  postPatch = ''
-    # https://github.com/TURROKS/CVE_Prioritizer/pull/32
-    substituteInPlace pyproject.toml \
-      --replace-fail "CVE Prioritizer" "cve-prioritizer"
-  '';
-
   build-system = with python3.pkgs; [ setuptools ];
 
   dependencies = with python3.pkgs; [
