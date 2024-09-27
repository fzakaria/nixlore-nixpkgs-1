From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python312Packages.tlsh: switch to pypa builder
Date: Fri, 27 Sep 2024 03:10:41 +0000
Message-ID: <344783.patch.cabaa399251c@nixpkgs.nixlore.dev>
In-Reply-To: <344783@nixpkgs.nixlore.dev>
References: <344783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344783/commits/cabaa399251c75b994277a54eb048c0f347699d7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tlsh/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/tlsh/default.nix b/pkgs/development/python-modules/tlsh/default.nix
index 3352620758a9..1fa605ccee2d 100644
--- a/pkgs/development/python-modules/tlsh/default.nix
+++ b/pkgs/development/python-modules/tlsh/default.nix
@@ -3,12 +3,13 @@
   buildPythonPackage,
   fetchFromGitHub,
   cmake,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "tlsh";
   version = "4.12.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "trendmicro";
@@ -19,6 +20,8 @@ buildPythonPackage rec {
 
   nativeBuildInputs = [ cmake ];
 
+  build-system = [ setuptools ];
+
   # no test data
   doCheck = false;
 
