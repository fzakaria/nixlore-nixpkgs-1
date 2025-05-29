From: "Hubert Jasudowicz" <hubert.jasudowicz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qmk: Add appdirs to propagatedBuildInputs
Date: Thu, 29 May 2025 17:00:47 +0000
Message-ID: <412129.patch.ac6d0b36cd8d@nixpkgs.nixlore.dev>
In-Reply-To: <412129@nixpkgs.nixlore.dev>
References: <412129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412129/commits/ac6d0b36cd8dd26f6d744c0a8fb4025ee5844e3a
X-GitHub-Login: chivay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without appdirs, qmk complains with:
$ qmk
Could not find module appdirs!
Would you like to install the required Python modules? [y/n]
---
 pkgs/by-name/qm/qmk/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/qm/qmk/package.nix b/pkgs/by-name/qm/qmk/package.nix
index 4d5d40f34469..32e18f3d584a 100644
--- a/pkgs/by-name/qm/qmk/package.nix
+++ b/pkgs/by-name/qm/qmk/package.nix
@@ -30,6 +30,7 @@ python3.pkgs.buildPythonApplication rec {
   propagatedBuildInputs =
     with python3.pkgs;
     [
+      appdirs
       dotty-dict
       hid
       hjson
