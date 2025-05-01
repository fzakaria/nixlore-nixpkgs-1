From: =?utf-8?q?S=C3=A9bastien_Maret?= <sebastien.maret@univ-grenoble-alpes.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gildas: fix update script
Date: Thu, 01 May 2025 18:02:41 +0000
Message-ID: <403379.patch.831796f08d4d@nixpkgs.nixlore.dev>
In-Reply-To: <403379@nixpkgs.nixlore.dev>
References: <403379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403379/commits/831796f08d4d862135b4a2f211126d48e5ee74b6
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The hash needs to be converted to SRI format with `nix-hash`.
---
 pkgs/by-name/gi/gildas/update.py | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gi/gildas/update.py b/pkgs/by-name/gi/gildas/update.py
index 19e0d09294b1..7f832232326e 100755
--- a/pkgs/by-name/gi/gildas/update.py
+++ b/pkgs/by-name/gi/gildas/update.py
@@ -85,11 +85,14 @@ def get_hash(srcVersion):
     """
 
     url = f"http://www.iram.fr/~gildas/dist/gildas-src-{srcVersion}.tar.xz"
-    srcHash = (
-        subprocess.check_output(["nix-prefetch-url", url, "--unpack"]).decode().strip()
+    srcHash = subprocess.check_output(["nix-prefetch-url", url]).decode().strip()
+    # Convert to SRI representation
+    srcSRIHash = (
+        subprocess.check_output(["nix-hash", "--to-sri", "--type", "sha256", srcHash])
+        .decode()
+        .strip()
     )
-
-    return f"sha256:{srcHash}"
+    return srcSRIHash
 
 
 def get_package_attribute(attr):
