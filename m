From: "Palmer Cox" <p@lmercox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mbrola: Fix compilation on Darwin
Date: Sun, 26 Jan 2025 03:24:18 +0000
Message-ID: <376876.patch.96b1cbde224f@nixpkgs.nixlore.dev>
In-Reply-To: <376876@nixpkgs.nixlore.dev>
References: <376876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376876/commits/96b1cbde224f96b94f655ca994c7776d59264003
X-GitHub-Login: DaGenix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like mbrola hasn't done a release in 6 years or so. In that
time, they have a few fixes for compiling on Darwin. However, picking up
those changes would require us to start packaging the latest git which
is unreleased. I tried grabbing the relevant patches, but they don't
seem to apply cleanly. So, instead, I just made some tweaks to the files
to get things to compile using substituteInPlace.

The first thing we patch is that the Makefile requests the "O6"
optimization level - which does not exist in gcc or clang - but is an
error in clang.

The second thing is that the project attempts to re-define the "swab"
function from unistd.h. Which maybe was necessary in the past, but now
is an error.
---
 pkgs/applications/audio/mbrola/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/applications/audio/mbrola/default.nix b/pkgs/applications/audio/mbrola/default.nix
index ade11f764c70..f9faa67d4552 100644
--- a/pkgs/applications/audio/mbrola/default.nix
+++ b/pkgs/applications/audio/mbrola/default.nix
@@ -29,6 +29,15 @@ let
       sha256 = "1w86gv6zs2cbr0731n49z8v6xxw0g8b0hzyv2iqb9mqcfh38l8zy";
     };
 
+    postPatch = ''
+      substituteInPlace Makefile \
+        --replace-fail 'O6' 'O3'
+      substituteInPlace Misc/common.h \
+        --replace-fail '|| defined(TARGET_OS_MAC)' ""
+      substituteInPlace Misc/common.c \
+        --replace-fail '|| defined(TARGET_OS_MAC)' ""
+    '';
+
     # required for cross compilation
     makeFlags = [ "CC=${stdenv.cc.targetPrefix}cc" ];
 
