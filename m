From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fixup! python3.aiotarfile: init at 0.5.1
Date: Sun, 04 Aug 2024 17:25:51 +0000
Message-ID: <332301.patch.1b376a2ef944@nixpkgs.nixlore.dev>
In-Reply-To: <332301@nixpkgs.nixlore.dev>
References: <332301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332301/commits/1b376a2ef944893a71185772604220fb0bfadf60
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiotarfile/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/aiotarfile/default.nix b/pkgs/development/python-modules/aiotarfile/default.nix
index 2361dd3e88ad..5b7722a3eb7d 100644
--- a/pkgs/development/python-modules/aiotarfile/default.nix
+++ b/pkgs/development/python-modules/aiotarfile/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   fetchFromGitHub,
-  gitUpdater,
+  nix-update-script,
 
   buildPythonPackage,
   unittestCheckHook,
@@ -24,8 +24,7 @@ buildPythonPackage rec {
     rev = "refs/tags/v${version}";
     hash = "sha256-DslG+XxIYb04I3B7m0fmRmE3hFCczF039QhSVdHGPL8=";
   };
-  # TODO(nicoo): extend updateScript to update Cargo.lock & cargoDeps.outputHashes
-  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
+  passthru.updateScript = nix-update-script { };
 
   cargoDeps = rustPlatform.importCargoLock {
     lockFile = ./Cargo.lock;
