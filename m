From: "Alexander Sieg" <alex@xanderio.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.dependency-track: increase memorySize to fix test
Date: Tue, 04 Mar 2025 08:48:59 +0000
Message-ID: <386951.patch.8be5f8f3709c@nixpkgs.nixlore.dev>
In-Reply-To: <386951@nixpkgs.nixlore.dev>
References: <386951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386951/commits/8be5f8f3709c1be2d737fdf421639bc6583548ef
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 28e18569a4f3adee736090b07085dffc07dc9eec)
---
 nixos/tests/dependency-track.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/dependency-track.nix b/nixos/tests/dependency-track.nix
index ab0d78827286..088ec8df82e3 100644
--- a/nixos/tests/dependency-track.nix
+++ b/nixos/tests/dependency-track.nix
@@ -16,6 +16,7 @@ import ./make-test-python.nix (
           virtualisation = {
             cores = 2;
             diskSize = 4096;
+            memorySize = 1024 * 2;
           };
 
           environment.systemPackages = with pkgs; [ curl ];
