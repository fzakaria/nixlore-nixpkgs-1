From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] element-{web,desktop}: 1.11.91 -> 1.11.95
Date: Thu, 06 Mar 2025 13:45:26 +0000
Message-ID: <381196.c2703896814@nixpkgs.nixlore.dev>
In-Reply-To: <381196@nixpkgs.nixlore.dev>
References: <381196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381196#issuecomment-2703896814
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Full diff to get the rc working:

```patch
diff --git i/pkgs/by-name/el/element-desktop/element-desktop-pin.nix w/pkgs/by-name/el/element-desktop/element-desktop-pin.nix
index ecdec1f89c8c..a33f526aef45 100644
--- i/pkgs/by-name/el/element-desktop/element-desktop-pin.nix
+++ w/pkgs/by-name/el/element-desktop/element-desktop-pin.nix
@@ -1,7 +1,7 @@
 {
-  "version" = "1.11.91";
+  "version" = "1.11.95-rc.0";
   "hashes" = {
-    "desktopSrcHash" = "sha256-nHA/j9V+vZUgY+eCCp/iO458GrXSkla+ruJbJjh9NJw=";
-    "desktopYarnHash" = "09k4kislf1zimbyn6m68bh2s3kpn2cs9h04wqli3j3qgkplcvxdv";
+    "desktopSrcHash" = "sha256-XvEUNKiSur9qS3uEU5o5ufXIj+9Aq2zi3nJpVQ6ZN5c=";
+    "desktopYarnHash" = "sha256-h5ZjpInF/qh/Cm46uzi1tTEUIbmHC/muV6X/FxGyFms=";
   };
 }
diff --git i/pkgs/by-name/el/element-desktop/keytar/default.nix w/pkgs/by-name/el/element-desktop/keytar/default.nix
index 80c1828c3caf..a6548b041c25 100644
--- i/pkgs/by-name/el/element-desktop/keytar/default.nix
+++ w/pkgs/by-name/el/element-desktop/keytar/default.nix
@@ -24,11 +24,11 @@ let

 in
 stdenv.mkDerivation rec {
-  pname = "keytar";
+  pname = "keytar-forked";
   inherit (pinData) version;

   src = fetchFromGitHub {
-    owner = "atom";
+    owner = "shiftkey";
     repo = "node-keytar";
     rev = "v${version}";
     hash = pinData.srcHash;
diff --git i/pkgs/by-name/el/element-desktop/keytar/pin.json w/pkgs/by-name/el/element-desktop/keytar/pin.json
index 626f5a62ea1d..5eba4a97a822 100644
--- i/pkgs/by-name/el/element-desktop/keytar/pin.json
+++ w/pkgs/by-name/el/element-desktop/keytar/pin.json
@@ -1,5 +1,5 @@
 {
-  "version": "7.9.0",
-  "srcHash": "sha256-Mnl0Im2hZJXJEtyXb5rgMntekkUAnOG2MN1bwfgh0eg=",
-  "npmHash": "sha256-ldfRWV+HXBdBYO2ZiGbVFSHV4/bMG43U7w+sJ4kpVUY="
+  "version": "7.10.0",
+  "srcHash": "sha256-G0IYBVB37ANnI/XEyzahs9DbTQLgUKmkDoGryRkra08=",
+  "npmHash": "sha256-bd4YK3AuD0N5Q9ijx1jqBRBL0WADhw1ZlaxspEctse4="
 }
diff --git i/pkgs/by-name/el/element-desktop/package.nix w/pkgs/by-name/el/element-desktop/package.nix
index 00626d26ecae..f6a8921c4d1c 100644
--- i/pkgs/by-name/el/element-desktop/package.nix
+++ w/pkgs/by-name/el/element-desktop/package.nix
@@ -67,8 +67,8 @@ stdenv.mkDerivation (
       yarn --offline run i18n
       yarn --offline run build:res

-      rm -rf node_modules/matrix-seshat node_modules/keytar
-      ${lib.optionalString useKeytar "ln -s ${keytar} node_modules/keytar"}
+      rm -rf node_modules/matrix-seshat node_modules/keytar-forked
+      ${lib.optionalString useKeytar "ln -s ${keytar} node_modules/keytar-forked"}
       ln -s $seshat node_modules/matrix-seshat

       runHook postBuild
diff --git i/pkgs/by-name/el/element-web-unwrapped/element-web-pin.nix w/pkgs/by-name/el/element-web-unwrapped/element-web-pin.nix
index 75bc7666939a..586f52884a7d 100644
--- i/pkgs/by-name/el/element-web-unwrapped/element-web-pin.nix
+++ w/pkgs/by-name/el/element-web-unwrapped/element-web-pin.nix
@@ -1,7 +1,7 @@
 {
-  "version" = "1.11.91";
+  "version" = "1.11.95-rc.0";
   "hashes" = {
-    "webSrcHash" = "sha256-kdjkmVkoJuV3SBFkVQr4IAi69mAs8V5i3qFOd66BP2s=";
-    "webYarnHash" = "sha256-in7qiGIXP+Ki820RB/uB2st2FIwrxjqYpdOmmLI6RSM=";
+    "webSrcHash" = "sha256-AMK3AZL6Ek6iE1ES71lTpdhexTzLSMIPpXayI1XtcqA=";
+    "webYarnHash" = "sha256-e9FwYNZEuqV3i2CGw3Ia3SuRkEGEJWWXF6RFNFZPkmQ=";
   };
 }
```
