From: "Ryan Trinkle" <ryan@trinkle.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mkBinaryCache: fix FileHashes
Date: Sun, 22 Dec 2024 00:01:06 +0000
Message-ID: <367241.patch.173de320197b@nixpkgs.nixlore.dev>
In-Reply-To: <367241@nixpkgs.nixlore.dev>
References: <367241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367241/commits/173de320197ba97f2daf46b7d229055cd3732df4
X-GitHub-Login: ryantrinkle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/binary-cache/make-binary-cache.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/binary-cache/make-binary-cache.py b/pkgs/build-support/binary-cache/make-binary-cache.py
index 589d005562b1..c9a860125906 100644
--- a/pkgs/build-support/binary-cache/make-binary-cache.py
+++ b/pkgs/build-support/binary-cache/make-binary-cache.py
@@ -23,7 +23,7 @@ for item in closures:
   with open(xzFile, "w") as f:
     subprocess.run("nix-store --dump %s | xz -c" % item["path"], stdout=f, shell=True)
 
-  fileHash = subprocess.run(["nix-hash", "--base32", "--type", "sha256", item["path"]], capture_output=True).stdout.decode().strip()
+  fileHash = subprocess.run(["nix-hash", "--base32", "--type", "sha256", "--flat", xzFile], capture_output=True).stdout.decode().strip()
   fileSize = os.path.getsize(xzFile)
 
   # Rename the .nar.xz file to its own hash to match "nix copy" behavior
