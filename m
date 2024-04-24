From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cert-viewer: use build-time version to generate manpage
Date: Wed, 24 Apr 2024 19:56:14 +0000
Message-ID: <306620.c2075733299@nixpkgs.nixlore.dev>
In-Reply-To: <306620@nixpkgs.nixlore.dev>
References: <306620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306620#issuecomment-2075733299
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if this is the right way, but this seems to work:

```patch
diff --git a/pkgs/by-name/ce/cert-viewer/package.nix b/pkgs/by-name/ce/cert-viewer/package.nix
index 806758f03aef..a29bca3c9ab3 100644
--- a/pkgs/by-name/ce/cert-viewer/package.nix
+++ b/pkgs/by-name/ce/cert-viewer/package.nix
@@ -2,6 +2,8 @@
 , fetchFromGitHub
 , lib
 , installShellFiles
+, buildPackages
+, stdenv
 }:

 buildGoModule rec {
@@ -21,8 +23,13 @@ buildGoModule rec {
     installShellFiles
   ];

-  postInstall = ''
-    $out/bin/cert-viewer --help-man > cert-viewer.1
+  postInstall =
+    if stdenv.buildPlatform.canExecute stdenv.hostPlatform
+    then ''
+      go run . --help-man > cert-viewer.1
+    '' else ''
+      ${lib.getExe buildPackages.cert-viewer} --help-man > cert-viewer.1
+    '' + ''
     installManPage cert-viewer.1
   '';
```
