From: "Moritz Heidkamp" <moritz@twoticketsplease.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/doc/manual/installation: improve explanation of when channels are updated
Date: Wed, 08 Jan 2025 15:03:04 +0000
Message-ID: <372162.patch.746afb1a0dad@nixpkgs.nixlore.dev>
In-Reply-To: <372162@nixpkgs.nixlore.dev>
References: <372162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372162/commits/746afb1a0dad6f67c0f7e26f6469f1737ea1fed8
X-GitHub-Login: DerGuteMoritz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The phrasing that channels are updated automatically "[when] all packages have been built" could be
read as "all packages have been built successfully". However, in reality, it only meant to say that
all packages have been *attempted* to be built, so a channel may still contain broken packages. This
patch aims to make this clearer by mentioning that only a selection of packages is required to be
built successfully and by pointing to the files which contain these selections.
---
 nixos/doc/manual/installation/upgrading.chapter.md | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/doc/manual/installation/upgrading.chapter.md b/nixos/doc/manual/installation/upgrading.chapter.md
index 86567c7a3d26..7e56cd20ef10 100644
--- a/nixos/doc/manual/installation/upgrading.chapter.md
+++ b/nixos/doc/manual/installation/upgrading.chapter.md
@@ -4,7 +4,9 @@ The best way to keep your NixOS installation up to date is to use one of
 the NixOS *channels*. A channel is a Nix mechanism for distributing Nix
 expressions and associated binaries. The NixOS channels are updated
 automatically from NixOS's Git repository after certain tests have
-passed and all packages have been built. These channels are:
+passed and a selection of packages has been built successfully
+(see `nixos/release-combined.nix` and `nixos/release-small.nix`).
+These channels are:
 
 -   *Stable channels*, such as [`nixos-24.11`](https://channels.nixos.org/nixos-24.11).
     These only get conservative bug fixes and package upgrades. For
