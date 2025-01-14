From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] the-legend-of-edgar: 1.36-unstable-2023-07-11 -> 1.37
Date: Tue, 14 Jan 2025 09:36:07 +0000
Message-ID: <373578.c2589437161@nixpkgs.nixlore.dev>
In-Reply-To: <373578@nixpkgs.nixlore.dev>
References: <373578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373578#issuecomment-2589437161
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed the crash as:

```diff
--- a/pkgs/by-name/th/the-legend-of-edgar/package.nix
+++ b/pkgs/by-name/th/the-legend-of-edgar/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   SDL2,
   SDL2_image,
   SDL2_mixer,
@@ -23,6 +24,15 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-hhzDNnoQCwHOwknABTz4a9AQ7MkU9vayi2tZvJtK1PQ=";
   };

+  patches = [
+    # Fix _FORTIFY_SOURCE startup crash:
+    #   https://github.com/riksweeney/edgar/pull/67
+    (fetchpatch {
+      url = "https://github.com/riksweeney/edgar/commit/cec80a04d765fd2f6563d1cf060ad5000f9efe0a.patch";
+      hash = "sha256-RJpIt7M3c989nXkWRTY+dIUGqqttyTTGx8s5u/iTWX4=";
+    })
+  ];
+
   nativeBuildInputs = [
     pkg-config
     gettext
```

Ready for review.
