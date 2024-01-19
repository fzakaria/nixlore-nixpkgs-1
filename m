From: "itzwam" <itzwam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 031/100] python311Packages.pyvoro: mark as broken and unmaintained, preparing for removal (#270041)
Date: Fri, 19 Jan 2024 00:09:59 +0000
Message-ID: <281912.patch.d218f5e6e375@nixpkgs.nixlore.dev>
In-Reply-To: <281912@nixpkgs.nixlore.dev>
References: <281912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281912/commits/d218f5e6e375bf04cddb3f7014e9b64eaa5e7e59
X-GitHub-Login: itzwam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7aa812b06df7453c6dbf93bd57a1e69bcb841926)

Co-authored-by: Antoine Pietri <antoine.pietri1@gmail.com>
---
 pkgs/development/python-modules/pyvoro/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/pyvoro/default.nix b/pkgs/development/python-modules/pyvoro/default.nix
index 802ad73a6411..595fa345f303 100644
--- a/pkgs/development/python-modules/pyvoro/default.nix
+++ b/pkgs/development/python-modules/pyvoro/default.nix
@@ -20,5 +20,15 @@ buildPythonPackage rec {
     description = "2D and 3D Voronoi tessellations: a python entry point for the voro++ library";
     license = licenses.mit;
     maintainers = [ ];
+
+    # Cython generated code is vendored directly and no longer compatible with
+    # newer versions of the CPython C API.
+    #
+    # Upstream explicitly removed the Cython source files from the source
+    # distribution, making it impossible for us to force-compile them:
+    # https://github.com/joe-jordan/pyvoro/commit/922bba6db32d44c2e1825228627a25aa891f9bc1
+    #
+    # No upstream activity since 2014.
+    broken = true;
   };
 }
