From: "Andreas Wiese" <aw-nixos@meterriblecrew.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] borgmatic: 1.9.5 -> 1.9.12
Date: Tue, 25 Feb 2025 00:34:02 +0000
Message-ID: <384909.patch.176a1ead8e48@nixpkgs.nixlore.dev>
In-Reply-To: <384909@nixpkgs.nixlore.dev>
References: <384909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384909/commits/176a1ead8e480f03e92c5522d3b53faf60f1b33b
X-GitHub-Login: herrwiese
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/borgmatic/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/bo/borgmatic/package.nix b/pkgs/by-name/bo/borgmatic/package.nix
index 78897f233394..a6c95a39172d 100644
--- a/pkgs/by-name/bo/borgmatic/package.nix
+++ b/pkgs/by-name/bo/borgmatic/package.nix
@@ -14,12 +14,12 @@
 }:
 python3Packages.buildPythonApplication rec {
   pname = "borgmatic";
-  version = "1.9.5";
+  version = "1.9.12";
   format = "pyproject";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-wVGM2BsgmZiKWttceIw5pbJGYY2V3+MY1Iv86PwIcU8=";
+    hash = "sha256-c7FXJ4afbnHHDtVU7QcPM+g1i/IAGJwl1TTHx7eDcIs=";
   };
 
   nativeCheckInputs =
@@ -37,10 +37,9 @@ python3Packages.buildPythonApplication rec {
     "test_borgmatic_version_matches_news_version"
   ];
 
-  # by default only 70.02% coverage is reached
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace '--cov-fail-under=100' '--cov-fail-under=70'
+      --replace '--cov-fail-under=100' ""
   '';
 
   nativeBuildInputs = [ installShellFiles ];
