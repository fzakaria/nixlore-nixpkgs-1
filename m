From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libjack2: remove unused eigen dependency
Date: Sat, 05 Apr 2025 06:36:08 +0000
Message-ID: <396218.patch.050590ec5c39@nixpkgs.nixlore.dev>
In-Reply-To: <396218@nixpkgs.nixlore.dev>
References: <396218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396218/commits/050590ec5c3988ce25f6bafcfd1829464e2ad176
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The eigen dependency was added in 9d0441434db401bf5fbfb0b8681e17ce7a04f3cb to support the iio plugin.
This plugin however was never included in our libjack.
Reason is, upstream requires both eigen and gtkIOStream for iio [1].

gtkIOstream [2] is mostly unmaintained upstream
and not even packaged in nixpkgs.
This means the eigen dependency is currently effectively unused.

[1] https://github.com/jackaudio/jack2/blob/43e1173e3060b2ebc9b6c54058464d5145afbf6e/wscript#L140-L149
[2] https://github.com/flatmax/gtkiostream
---
 pkgs/misc/jackaudio/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/misc/jackaudio/default.nix b/pkgs/misc/jackaudio/default.nix
index 78e32544b1a3..dbf04975730b 100644
--- a/pkgs/misc/jackaudio/default.nix
+++ b/pkgs/misc/jackaudio/default.nix
@@ -9,7 +9,6 @@
   libsamplerate,
   libsndfile,
   readline,
-  eigen,
   celt,
   wafHook,
   # Darwin Dependencies
@@ -73,7 +72,6 @@ stdenv.mkDerivation (finalAttrs: {
       libsamplerate
       libsndfile
       readline
-      eigen
       celt
       optDbus
       optPythonDBus
