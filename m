From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gallery-dl: fix `checkPhase` on case-insensitive filesystems
Date: Mon, 10 Feb 2025 01:05:32 +0000
Message-ID: <380774.patch.6ba83bd90d8e@nixpkgs.nixlore.dev>
In-Reply-To: <380774@nixpkgs.nixlore.dev>
References: <380774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380774/commits/6ba83bd90d8e4b3d88a0cabbea5c6076da5b5816
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gallery-dl/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ga/gallery-dl/package.nix b/pkgs/by-name/ga/gallery-dl/package.nix
index fcd9486862a0..47bbaf12a2c8 100644
--- a/pkgs/by-name/ga/gallery-dl/package.nix
+++ b/pkgs/by-name/ga/gallery-dl/package.nix
@@ -21,6 +21,13 @@ python3Packages.buildPythonApplication {
     hash = "sha256-wFQtpHkMPscrGhk5tNGc38rPHbFuoDMuvO50KYR+j9M=";
   };
 
+  postPatch = ''
+    # Fix tests on case-insensitive filesystems (e.g., on Darwin).
+    if [ -f test/results/e621.py~nix~case~hack~1 ]; then
+      mv test/results/e621.py~nix~case~hack~1 test/results/e621-tags.py
+    fi
+  '';
+
   build-system = [ python3Packages.setuptools ];
 
   dependencies = [
