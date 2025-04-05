From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libjack2: remove unused readline and libsndfile dependencies
Date: Sat, 05 Apr 2025 06:36:09 +0000
Message-ID: <396218.patch.9e12b821407a@nixpkgs.nixlore.dev>
In-Reply-To: <396218@nixpkgs.nixlore.dev>
References: <396218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396218/commits/9e12b821407ac46d18ba79db6c7364f74e875e56
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These dependencies were used in example tools and projects.
The example tools and projects were never built in nix,
and were removed in the upstream 1.9.22 release [1].

This makes `readline` and `libsndfile` unused dependencies that should be cleaned up.

[1] https://github.com/jackaudio/jack2/releases/tag/v1.9.22
---
 pkgs/misc/jackaudio/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/misc/jackaudio/default.nix b/pkgs/misc/jackaudio/default.nix
index dbf04975730b..33b799cf45ec 100644
--- a/pkgs/misc/jackaudio/default.nix
+++ b/pkgs/misc/jackaudio/default.nix
@@ -7,8 +7,6 @@
   python3Packages,
   makeWrapper,
   libsamplerate,
-  libsndfile,
-  readline,
   celt,
   wafHook,
   # Darwin Dependencies
@@ -70,8 +68,6 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs =
     [
       libsamplerate
-      libsndfile
-      readline
       celt
       optDbus
       optPythonDBus
