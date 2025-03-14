From: "ruro" <ruro.ruro@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.ipython: add docrepr as an optional dependency
Date: Fri, 14 Mar 2025 00:58:00 +0000
Message-ID: <389702.patch.6fabac0c517e@nixpkgs.nixlore.dev>
In-Reply-To: <389702@nixpkgs.nixlore.dev>
References: <389702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389702/commits/6fabac0c517e64171c8dd171c0cfe308b0c2f068
X-GitHub-Login: ruro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ipython/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/ipython/default.nix b/pkgs/development/python-modules/ipython/default.nix
index 0b8e9977050e..e54ee9337fe2 100644
--- a/pkgs/development/python-modules/ipython/default.nix
+++ b/pkgs/development/python-modules/ipython/default.nix
@@ -22,6 +22,7 @@
   typing-extensions,
 
   # Optional dependencies
+  docrepr,
   ipykernel,
   ipyparallel,
   ipywidgets,
@@ -69,6 +70,7 @@ buildPythonPackage rec {
     ++ lib.optionals (pythonOlder "3.12") [ typing-extensions ];
 
   optional-dependencies = {
+    docrepr = [ docrepr ];
     kernel = [ ipykernel ];
     nbconvert = [ nbconvert ];
     nbformat = [ nbformat ];
