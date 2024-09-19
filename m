From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xen: drop stubdomains TODO note
Date: Thu, 19 Sep 2024 20:23:18 +0000
Message-ID: <343111.patch.32b499ecab0f@nixpkgs.nixlore.dev>
In-Reply-To: <343111@nixpkgs.nixlore.dev>
References: <343111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343111/commits/32b499ecab0f4f5971615eb6d53cb1fa42136b05
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It has been decided in #343111 that we should not build MiniOS
stubdomains, and instead use Linux-based ones for now.

Once MirageOS or Unikraft is packaged, we can switch to using those
microkernels as stubdomains.

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/applications/virtualization/xen/generic/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/virtualization/xen/generic/default.nix b/pkgs/applications/virtualization/xen/generic/default.nix
index f7bbde81663f..fbbefa95d61d 100644
--- a/pkgs/applications/virtualization/xen/generic/default.nix
+++ b/pkgs/applications/virtualization/xen/generic/default.nix
@@ -426,8 +426,6 @@ stdenv.mkDerivation (finalAttrs: {
     "xen" # Build the Xen Hypervisor.
     "tools" # Build the userspace tools, such as `xl`.
     "docs" # Build the Xen Documentation
-    # TODO: Enable the Stubdomains target. This requires another pre-fetched source: mini-os. Currently, Xen appears to build a limited version of stubdomains which does not include mini-os.
-    # "stubdom"
   ];
 
   enableParallelBuilding = true;
