From: "wamirez" <wamirez@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc: clarify consequences of `lib.meta.setName`
Date: Wed, 15 May 2024 10:27:34 +0000
Message-ID: <311902.patch.7acc08c9833e@nixpkgs.nixlore.dev>
In-Reply-To: <311902@nixpkgs.nixlore.dev>
References: <311902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311902/commits/7acc08c9833e876447675f2a89e1a154e22fa6bc
X-GitHub-Login: wamirez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And remove unnecessary mention of `nix-env`
---
 lib/meta.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/lib/meta.nix b/lib/meta.nix
index 675e1912d4be..9a97afb1aa9b 100644
--- a/lib/meta.nix
+++ b/lib/meta.nix
@@ -26,8 +26,12 @@ rec {
   dontDistribute = drv: addMetaAttrs { hydraPlatforms = []; } drv;
 
 
-  /* Change the symbolic name of a package for presentation purposes
-     (i.e., so that nix-env users can tell them apart).
+  /*
+  Change the [symbolic name of a derivation](https://nixos.org/manual/nix/stable/language/derivations.html#attr-name).
+
+  :::{.warning}
+  Dependent derivations will be rebuilt when the symbolic name is changed.
+  :::
   */
   setName = name: drv: drv // {inherit name;};
 
