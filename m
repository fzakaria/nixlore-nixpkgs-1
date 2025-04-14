From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [python-updates] major updates 2025-03-03
Date: Mon, 14 Apr 2025 15:07:11 +0000
Message-ID: <386892.c2802030833@nixpkgs.nixlore.dev>
In-Reply-To: <386892@nixpkgs.nixlore.dev>
References: <386892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386892#issuecomment-2802030833
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this broke `normcap` because `jeepney==0.8.0 not satisfied by version 0.9.0`

```patch
diff --git a/pkgs/by-name/no/normcap/package.nix b/pkgs/by-name/no/normcap/package.nix
index 29d8664ea2ce..f4e37545e7c3 100644
--- a/pkgs/by-name/no/normcap/package.nix
+++ b/pkgs/by-name/no/normcap/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   python3,
   fetchFromGitHub,
+  fetchFromGitLab,
   tesseract4,
   leptonica,
   wl-clipboard,
@@ -14,7 +15,25 @@
 
 let
 
-  ps = python3.pkgs;
+  python = python3.override {
+    packageOverrides = self: super: {
+      jeepney = super.jeepney.overridePythonAttrs (oldAttrs: rec {
+        version = "0.8";
+
+        src = fetchFromGitLab {
+          inherit (oldAttrs.src) owner repo;
+          tag = version;
+          hash = "sha256-48GXhPgeVo+megywIA92lKEfkODktAtXj3AVdkh6aBw=";
+        };
+
+        nativeCheckInputs = oldAttrs.nativeCheckInputs or [ ] ++ [
+          self.async-timeout
+        ];
+      });
+    };
+  };
+
+  ps = python.pkgs;
 
   wrapperDeps =
     [
