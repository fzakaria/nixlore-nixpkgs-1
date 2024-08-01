From: "Kaleb Olson" <kalebroyolson+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Set literal NIX_PATH in 'other distro' docs
Date: Thu, 01 Aug 2024 03:03:16 +0000
Message-ID: <331433.patch.6c74729b012b@nixpkgs.nixlore.dev>
In-Reply-To: <331433@nixpkgs.nixlore.dev>
References: <331433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331433/commits/6c74729b012b6354289f18996d6905a330466cb0
X-GitHub-Login: frozenkro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting `NIX_PATH="$NIX_PATH"` doesn't work in this context.
As of NixOS/nix@ec9dd9a , nix is no longer setting NIX_PATH on non-nixOS distros.
---
 .../manual/installation/installing-from-other-distro.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/doc/manual/installation/installing-from-other-distro.section.md b/nixos/doc/manual/installation/installing-from-other-distro.section.md
index 38f0e5301472..c52a8a3125c5 100644
--- a/nixos/doc/manual/installation/installing-from-other-distro.section.md
+++ b/nixos/doc/manual/installation/installing-from-other-distro.section.md
@@ -125,7 +125,7 @@ The first steps to all these are the same:
     :::
 
     ```ShellSession
-    $ sudo PATH="$PATH" NIX_PATH="$NIX_PATH" `which nixos-install` --root /mnt
+    $ sudo PATH="$PATH" NIX_PATH="$HOME/.nix-defexpr/channels" `which nixos-install` --root /mnt
     ```
 
     Again, please refer to the `nixos-install` step in
