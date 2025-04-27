From: "olivia-fl" <olivia-fl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3.withPackages in nativeBuildInputs uses wrong architecture when cross-compiling
Date: Sun, 27 Apr 2025 22:31:13 +0000
Message-ID: <305858.c2833670511@nixpkgs.nixlore.dev>
In-Reply-To: <305858@nixpkgs.nixlore.dev>
References: <305858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305858#issuecomment-2833670511
X-GitHub-Login: olivia-fl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@camelpunch I do not, sorry. Possibly this (completely untested) patch would help?

```diff
diff --git a/pkgs/servers/klipper/default.nix b/pkgs/servers/klipper/default.nix
index 2f87a3e928ad..fd10fb80f1de 100644
--- a/pkgs/servers/klipper/default.nix
+++ b/pkgs/servers/klipper/default.nix
@@ -1,4 +1,5 @@
 {
+  buildPackages,
   stdenv,
   lib,
   fetchFromGitHub,
@@ -23,7 +24,7 @@ stdenv.mkDerivation rec {
 
   # NB: This is needed for the postBuild step
   nativeBuildInputs = [
-    (python3.withPackages (p: with p; [ cffi ]))
+    (buildPackages.python3.withPackages (p: with p; [ cffi ]))
     makeWrapper
   ];
 ```
