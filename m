From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mypy: add a comment so that we don't forget why the nixosTests is there
Date: Thu, 06 Jun 2024 12:02:48 +0000
Message-ID: <317724.patch.3d462704d441@nixpkgs.nixlore.dev>
In-Reply-To: <317724@nixpkgs.nixlore.dev>
References: <317724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317724/commits/3d462704d441c6148969d4d9214646733ca1dbe4
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/mypy/default.nix b/pkgs/development/python-modules/mypy/default.nix
index 5dad7136d271..ffdd8bc5ac2c 100644
--- a/pkgs/development/python-modules/mypy/default.nix
+++ b/pkgs/development/python-modules/mypy/default.nix
@@ -120,6 +120,7 @@ buildPythonPackage rec {
     ];
 
   passthru.tests = {
+    # Failing typing checks on the test-driver result in channel blockers.
     inherit (nixosTests) nixos-test-driver;
   };
 
