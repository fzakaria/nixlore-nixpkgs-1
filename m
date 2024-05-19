From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dbeaver-bin: install to `$out/opt`, wrap program, add `.desktop` file
Date: Sun, 19 May 2024 23:49:09 +0000
Message-ID: <312374.c2119457175@nixpkgs.nixlore.dev>
In-Reply-To: <312374@nixpkgs.nixlore.dev>
References: <312374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312374#issuecomment-2119457175
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting this:

````
Could not start dynamically linked executable: /nix/store/lxbhw14jicd4qq1bdyn38zsp5sdvcf67-dbeaver-bin-24.0.4/opt/dbeaver/dbeaver
NixOS cannot run dynamically linked executables intended for generic
linux environments out of the box. For more information, see:
https://nix.dev/permalink/stub-ld
````
Here is a patch to fix it by using autoPatchelfHook:
````diff
diff --git a/pkgs/by-name/db/dbeaver-bin/package.nix b/pkgs/by-name/db/dbeaver-bin/package.nix
index 4af2d9153a99..8e0c68b95942 100644
--- a/pkgs/by-name/db/dbeaver-bin/package.nix
+++ b/pkgs/by-name/db/dbeaver-bin/package.nix
@@ -4,6 +4,7 @@
 , makeWrapper
 , openjdk17
 , gnused
+, autoPatchelfHook
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
@@ -13,6 +14,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     makeWrapper
     gnused
+    autoPatchelfHook
   ];
 
   src =
```
