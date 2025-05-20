From: "Shogo Takata" <peshogo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dockerTools: fix build failure when building in vm
Date: Tue, 20 May 2025 02:46:42 +0000
Message-ID: <408932.patch.00efca8c0ccf@nixpkgs.nixlore.dev>
In-Reply-To: <408932@nixpkgs.nixlore.dev>
References: <408932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408932/commits/00efca8c0ccf7374ac8f4d6a521f6977e6d0bce1
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes build failure for nixos.tests.docker-tools.
The tar command below the changed line relied on the $out directory
being created but it is not being created after the commit below.
97ed6b4565e76286062e6942517a71ae4c9cac72
---
 pkgs/build-support/docker/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
index ca3692029181..09096dfc78a2 100644
--- a/pkgs/build-support/docker/default.nix
+++ b/pkgs/build-support/docker/default.nix
@@ -392,6 +392,7 @@ rec {
 
       postMount = ''
         echo "Packing raw image..."
+        mkdir -p $out
         tar -C mnt --hard-dereference --sort=name --mtime="@$SOURCE_DATE_EPOCH" -cf $out/layer.tar .
       '';
 
