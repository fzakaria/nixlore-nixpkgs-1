From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: patchShebangs: patchShebangs breaking the wrapped script on 24.11
Date: Sat, 12 Apr 2025 04:22:16 +0000
Message-ID: <398060.c2798453155@nixpkgs.nixlore.dev>
In-Reply-To: <398060@nixpkgs.nixlore.dev>
References: <398060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398060#issuecomment-2798453155
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If anyone wants at hotfix for authentik specifically (given that the backport would cause significant rebuilds and thus will probably be somewhat delayed if implemented at all with 25.05 coming out next month):

```diff
diff --git a/pkgs/by-name/au/authentik/package.nix b/pkgs/by-name/au/authentik/package.nix
index 552c128d38fa..35224f3e1613 100644
--- a/pkgs/by-name/au/authentik/package.nix
+++ b/pkgs/by-name/au/authentik/package.nix
@@ -12,6 +12,7 @@
   nodejs,
   python312,
   makeWrapper,
+  bash,
 }:

 let
@@ -343,6 +344,7 @@ stdenvNoCC.mkDerivation {
   postPatch = ''
     rm Makefile
     patchShebangs lifecycle/ak
+    sed -i -E "1 c\\${bash}/bin/bash" lifecycle/ak

     # This causes issues in systemd services
     substituteInPlace lifecycle/ak \
```
