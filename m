From: "ghpzin" <ghpzin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/docker-tools-overlay: fix test
Date: Sat, 12 Oct 2024 16:36:21 +0000
Message-ID: <348113.patch.c14ec3582e81@nixpkgs.nixlore.dev>
In-Reply-To: <348113@nixpkgs.nixlore.dev>
References: <348113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348113/commits/c14ec3582e818eeb170616a148916174cd8f5592
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- change `virtualisation.docker.storageDriver` from deprecated `overlay`
to `overlay2`. Using `overlay` dockerd fails to start with error:
`ERROR: the overlay storage-driver has been deprecated and removed`
https://docs.docker.com/engine/deprecated/#legacy-overlay-storage-driver
---
 nixos/tests/docker-tools-overlay.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/docker-tools-overlay.nix b/nixos/tests/docker-tools-overlay.nix
index 6781388e639b..14e33899affc 100644
--- a/nixos/tests/docker-tools-overlay.nix
+++ b/nixos/tests/docker-tools-overlay.nix
@@ -12,7 +12,7 @@ import ./make-test-python.nix ({ pkgs, ... }:
       { ... }:
       {
         virtualisation.docker.enable = true;
-        virtualisation.docker.storageDriver = "overlay";  # defaults to overlay2
+        virtualisation.docker.storageDriver = "overlay2";
       };
   };
 
