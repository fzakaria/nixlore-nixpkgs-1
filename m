From: "Alexander Sieg" <alex@xanderio.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixosTests.dependency-track: increase memorySize to fix test
Date: Sun, 02 Mar 2025 15:52:29 +0000
Message-ID: <386408.patch.28e18569a4f3@nixpkgs.nixlore.dev>
In-Reply-To: <386408@nixpkgs.nixlore.dev>
References: <386408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386408/commits/28e18569a4f3adee736090b07085dffc07dc9eec
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
