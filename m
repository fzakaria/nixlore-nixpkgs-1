From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] remarshal_0_17: fix tests on pinned tomlkit version
Date: Sun, 27 Apr 2025 18:49:30 +0000
Message-ID: <402338.patch.b4892bcaddf1@nixpkgs.nixlore.dev>
In-Reply-To: <402338@nixpkgs.nixlore.dev>
References: <402338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402338/commits/b4892bcaddf1e8e088f17e6cdca2a85143cf382f
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Likely a backported API breakage in the updated Python interpreters.
---
 pkgs/by-name/re/remarshal_0_17/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/re/remarshal_0_17/package.nix b/pkgs/by-name/re/remarshal_0_17/package.nix
index 112df133fcd0..c3813d5c80e6 100644
--- a/pkgs/by-name/re/remarshal_0_17/package.nix
+++ b/pkgs/by-name/re/remarshal_0_17/package.nix
@@ -3,6 +3,7 @@
   python3Packages,
   fetchFromGitHub,
   fetchPypi,
+  fetchpatch,
 }:
 
 let
@@ -16,6 +17,13 @@ let
           inherit version;
           hash = "sha256-7vNPujmDTU1rc8m6fz5NHEF6Tlb4mn6W4JDdDSS4+zw=";
         };
+        patches = [
+          (fetchpatch {
+            url = "https://github.com/python-poetry/tomlkit/commit/05d9be1c2b2a95a4eb3a53d999f1483dd7abae5a.patch";
+            hash = "sha256-9pLGxcGHs+XoKrqlh7Q0dyc07XrK7J6u2T7Kvfd0ICc=";
+            excludes = [ ".github/workflows/tests.yml" ];
+          })
+        ];
       });
     };
   };
