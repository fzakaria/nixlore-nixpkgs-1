From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python3Packages.ezdxf: add updateScript
Date: Fri, 28 Mar 2025 07:56:58 +0000
Message-ID: <393920.patch.ab0f65f3a16e@nixpkgs.nixlore.dev>
In-Reply-To: <393920@nixpkgs.nixlore.dev>
References: <393920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393920/commits/ab0f65f3a16e9074b69d95a19b999a5f55cefb79
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ezdxf/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/ezdxf/default.nix b/pkgs/development/python-modules/ezdxf/default.nix
index fd6cd988cd00..9163f7142955 100644
--- a/pkgs/development/python-modules/ezdxf/default.nix
+++ b/pkgs/development/python-modules/ezdxf/default.nix
@@ -18,6 +18,7 @@
   withGui ? false,
   qt6,
   librecad,
+  gitUpdater,
 }:
 
 buildPythonPackage rec {
@@ -87,6 +88,12 @@ buildPythonPackage rec {
     }/fonts" fonts/librecad
   '';
 
+  # The default updateScript of Python packages does not filter prerelease versions.
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "v";
+    allowedVersions = "^[0-9]+\\.[0-9]+\\.[0-9]+$";
+  };
+
   meta = {
     description = "Python package to read and write DXF drawings (interface to the DXF file format)";
     mainProgram = "ezdxf";
