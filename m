From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] feat(node-packages): verdaccio
Date: Fri, 19 Jun 2026 07:23:38 +0000
Message-ID: <398441.c4749392818@nixpkgs.nixlore.dev>
In-Reply-To: <398441@nixpkgs.nixlore.dev>
References: <398441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398441#issuecomment-4749392818
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could update to the latest Verdaccio 6.7.2 with this diff:

```diff
modified   ops/hetzner/modules/verdaccio/upstream-pkgs.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation (
       owner = "verdaccio";
       repo = finalAttrs.pname;
       rev = "v${finalAttrs.version}";
-      hash = "sha256-uL2Gc0LgNJF/n6gvHw6ddIzh5XI8F7+BFSshx9jSiuI=";
+      hash = "sha256-8VjQp+iOwlmViAaQ4/yZ2sHhzr9QqrQ/5fojFIMFqVM=";
     };
 
     missing-hashes = stdenv.mkDerivation {
@@ -34,12 +34,12 @@ stdenv.mkDerivation (
       '';
       outputHashAlgo = "sha256";
       outputHashMode = "recursive";
-      outputHash = "sha256-D6WEwx+LLfN5eveolXOkH+etJnwtWJjJj9rzsF0XsIU=";
+      outputHash = "sha256-k2S4ONxA4ERhwwcPeNf5ijDsFG6zqUlgyHTdHSyYcbI=";
     };
   in
   {
     pname = "verdaccio";
-    version = "6.2.4";
+    version = "6.7.2";
 
     inherit src;
 
@@ -52,13 +52,12 @@ stdenv.mkDerivation (
     missingHashes = "${missing-hashes}/missing-hashes.json";
     offlineCache = yarn-berry.fetchYarnBerryDeps {
       inherit (finalAttrs) src missingHashes;
-      hash = "sha256-fb74sE+2kstSrTOnwHvj34nrQ+hckkTQdOVJze6qcEY=";
+      hash = "sha256-RIa23cZn/YnfmtHPoZJQCVntb7klHVibx5OF5Dywghc=";
     };
 
     buildPhase = ''
       runHook preBuild
 
-      yarn install
       yarn run build
 
       runHook postBuild
```
