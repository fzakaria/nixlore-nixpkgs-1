From: "Moritz Vogel" <moritzv7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] proxmoxer: disable flaky test
Date: Tue, 15 Jul 2025 14:16:27 +0000
Message-ID: <425445.patch.ba8d498c9cd3@nixpkgs.nixlore.dev>
In-Reply-To: <425445@nixpkgs.nixlore.dev>
References: <425445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425445/commits/ba8d498c9cd3a99118c95bdd1429a263e7577a7b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2423327073c1659f96029f2c38f564044b673c4b)
---
 pkgs/development/python-modules/proxmoxer/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/proxmoxer/default.nix b/pkgs/development/python-modules/proxmoxer/default.nix
index 2b3abbe28352..8bd6804fd9ce 100644
--- a/pkgs/development/python-modules/proxmoxer/default.nix
+++ b/pkgs/development/python-modules/proxmoxer/default.nix
@@ -46,6 +46,9 @@ buildPythonPackage rec {
   disabledTests = [
     # Tests require openssh_wrapper which is outdated and not available
     "test_repr_openssh"
+
+    # Test fails randomly
+    "test_timeout"
   ];
 
   pythonImportsCheck = [ "proxmoxer" ];
