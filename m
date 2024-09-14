From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.beautifulsoup4: fix tests
Date: Sat, 14 Sep 2024 11:11:20 +0000
Message-ID: <341804.patch.a932839b39f2@nixpkgs.nixlore.dev>
In-Reply-To: <341804@nixpkgs.nixlore.dev>
References: <341804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341804/commits/a932839b39f2783c3cdd5646c8c9b94b85fa7950
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/beautifulsoup4/default.nix            | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/beautifulsoup4/default.nix b/pkgs/development/python-modules/beautifulsoup4/default.nix
index 4ebcfd4128df..574a8600d67d 100644
--- a/pkgs/development/python-modules/beautifulsoup4/default.nix
+++ b/pkgs/development/python-modules/beautifulsoup4/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  fetchpatch,
   chardet,
   hatchling,
   html5lib,
@@ -37,6 +38,14 @@ buildPythonPackage rec {
     hash = "sha256-dOPRko7cBw0hdIGFxG4/szSQ8i9So63e6a7g9Pd4EFE=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "tests.patch";
+      url = "https://git.launchpad.net/beautifulsoup/patch/?id=9786a62726de5a8caba10021c4d4a58c8a3e9e3f";
+      hash = "sha256-FOMoJjT0RgqKjbTLN/qCuc0HjhKeenMcgwb9Fp8atAY=";
+    })
+  ];
+
   nativeBuildInputs = [
     hatchling
     sphinxHook
