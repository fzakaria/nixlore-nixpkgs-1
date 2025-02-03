From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pshash: init at 0.1.14.6
Date: Mon, 03 Feb 2025 21:26:02 +0000
Message-ID: <371852.c2632111721@nixpkgs.nixlore.dev>
In-Reply-To: <371852@nixpkgs.nixlore.dev>
References: <371852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371852#issuecomment-2632111721
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would suggest to run the tests:
```diff
diff --git a/pkgs/by-name/ps/pshash/package.nix b/pkgs/by-name/ps/pshash/package.nix
index a708709141f7..d73b7774929b 100644
--- a/pkgs/by-name/ps/pshash/package.nix
+++ b/pkgs/by-name/ps/pshash/package.nix
@@ -13,9 +13,15 @@ haskellPackages.mkDerivation rec {
     hash = "sha256-2lb8WxZb9e3hTnBiXAbyOer9EqbBEsnOAbJfPPdvIGc=";
   };
 
+  postPatch = ''
+    patchShebangs --build test/output.sh
+    substituteInPlace test/output.sh \
+      --replace-fail 'compare "$cmd -f /' "# "
+  '';
+
   isLibrary = false;
   isExecutable = true;
-  doCheck = false;
+  doCheck = true;
 
   executableHaskellDepends = with haskellPackages; [
     base
@@ -23,6 +29,12 @@ haskellPackages.mkDerivation rec {
     directory
   ];
 
+  checkPhase = ''
+    runHook preCheck
+    test/output.sh dist/build/pshash/pshash
+    runHook postCheck
+  '';
+
   license = lib.licenses.mit;
   description = "Functional pseudo-hash password creation tool";
   homepage = "https://github.com/thornoar/pshash";
```
