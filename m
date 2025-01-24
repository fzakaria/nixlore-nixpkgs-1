From: "LordMZTE" <LordMZTE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goneovim: init at v0.6.11
Date: Fri, 24 Jan 2025 10:56:08 +0000
Message-ID: <370644.c2612241185@nixpkgs.nixlore.dev>
In-Reply-To: <370644@nixpkgs.nixlore.dev>
References: <370644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370644#issuecomment-2612241185
X-GitHub-Login: LordMZTE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's something I tried, but unfortunately, the `qt` package here also doesn't build due to the go.sum file being invalid or something. Maybe you can build on it, though:
```patch
diff --git a/pkgs/by-name/go/goneovim/package.nix b/pkgs/by-name/go/goneovim/package.nix
index 97d569015e81..687c1f5f4c6f 100644
--- a/pkgs/by-name/go/goneovim/package.nix
+++ b/pkgs/by-name/go/goneovim/package.nix
@@ -3,6 +3,21 @@
   fetchFromGitHub,
   lib,
 }:
+let
+  qt = buildGoModule {
+    pname = "qt";
+    version = "0-unstable-2020-09-04";
+
+    src = fetchFromGitHub {
+      owner = "akiyosi";
+      repo = "qt";
+      rev = "b43fff373ad5827e64511dc28e989de2381ed258";
+      hash = "sha256-cFiI5hD6trQiGDi+Viqk62km9wvkXHJpJzU2YDcVbzU=";
+    };
+
+    vendorHash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
+  };
+in
 buildGoModule rec {
   pname = "goneovim";
   version = "0.6.11";
@@ -16,6 +31,10 @@ buildGoModule rec {
 
   vendorHash = "sha256-n4R6dCXb7bBPfVNl5mkV+t+bkO9G/AT9NzBmlIJZq+M=";
 
+  preBuild = ''
+    ${qt}/bin/qtsetup
+  '';
+
   patches = [ ./version.patch ];
 
   meta = {
```
