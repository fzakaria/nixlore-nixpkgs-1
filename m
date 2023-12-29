From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alacritty: 0.12.3 -> 0.13.0
Date: Fri, 29 Dec 2023 14:39:02 +0000
Message-ID: <277316.c1872137764@nixpkgs.nixlore.dev>
In-Reply-To: <277316@nixpkgs.nixlore.dev>
References: <277316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277316#issuecomment-1872137764
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`alacritty-theme` also needs to be updated, for instance with `nix-shell maintainers/scripts/update.nix --argstr package alacritty-theme` :
```patch
diff --git i/pkgs/data/themes/alacritty-theme/default.nix w/pkgs/data/themes/alacritty-theme/default.nix
index e8dd692eb6e4..ea5a426f624a 100644
--- i/pkgs/data/themes/alacritty-theme/default.nix
+++ w/pkgs/data/themes/alacritty-theme/default.nix
@@ -6,13 +6,13 @@
 
 stdenvNoCC.mkDerivation (self: {
   name = "alacritty-theme";
-  version = "unstable-2023-11-07";
+  version = "unstable-2023-12-28";
 
   src = fetchFromGitHub {
     owner = "alacritty";
     repo = "alacritty-theme";
-    rev = "808b81b2e88884e8eca5d951b89f54983fa6c237";
-    hash = "sha256-g5tM6VBPLXin5s7X0PpzWOOGTEwHpVUurWOPqM/O13A=";
+    rev = "b7a59c92fd54a005893b99479fb0aa466a37a4b7";
+    hash = "sha256-UBWH4Q9MliqcolFq1tZrfRdzCkUO1pRn84qvZEVw8Gg=";
   };
 
   dontConfigure = true;
```

PS: submitted as [a PR against your PR branch](https://github.com/r-vdp/nixpkgs/pull/1)
