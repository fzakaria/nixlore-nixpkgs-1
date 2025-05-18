From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lazyjournal: 0.7.3 -> 0.7.8
Date: Sun, 18 May 2025 00:05:52 +0000
Message-ID: <408204.patch.99fddaec69fb@nixpkgs.nixlore.dev>
In-Reply-To: <408204@nixpkgs.nixlore.dev>
References: <408204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408204/commits/99fddaec69fb493efc655b61f10a2533d967de55
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lazyjournal/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/la/lazyjournal/package.nix b/pkgs/by-name/la/lazyjournal/package.nix
index 2b36b92e32f1..2586ade74e3f 100644
--- a/pkgs/by-name/la/lazyjournal/package.nix
+++ b/pkgs/by-name/la/lazyjournal/package.nix
@@ -5,7 +5,7 @@
   nix-update-script,
 }:
 let
-  version = "0.7.3";
+  version = "0.7.8";
 in
 buildGoModule {
   pname = "lazyjournal";
@@ -15,16 +15,20 @@ buildGoModule {
     owner = "Lifailon";
     repo = "lazyjournal";
     tag = version;
-    hash = "sha256-uu36MmBT2K7ToeWcOxR/7ZvEVw+a3nj/zeA1ZbLTbYE=";
+    hash = "sha256-d+wiq6q5lxE17nCKZvl75xBsLMKz1AjxhLFH6GYX7Y0=";
   };
 
-  vendorHash = "sha256-1tQ0ZFww9VCnoRzmOQw9RaiRJmTRErAio13uAAKtgTw=";
+  vendorHash = "sha256-faMGgTJuD/6CqR+OfGknE0dGdDOSwoODySNcb3kBLv8=";
 
   ldflags = [
     "-s"
     "-w"
   ];
 
+  # All checks expect a FHS environment with e.g. log files present,
+  # which is evidently not possible in a build environment
+  doCheck = false;
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
