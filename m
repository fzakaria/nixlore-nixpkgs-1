From: "Yureka" <yureka@cyberchaos.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] gclient2nix: fix attrs -> args
Date: Mon, 07 Apr 2025 11:15:08 +0000
Message-ID: <396801.patch.8f23ec8c3af3@nixpkgs.nixlore.dev>
In-Reply-To: <396801@nixpkgs.nixlore.dev>
References: <396801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396801/commits/8f23ec8c3af3c03bc76b3dc404f51f9279bc7baf
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This matches what importGclientDeps actually expects. Whoops

(cherry picked from commit c18b083a06842c4edeb0840af7c47ec5c06ebe93)
---
 pkgs/by-name/gc/gclient2nix/gclient2nix.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gc/gclient2nix/gclient2nix.py b/pkgs/by-name/gc/gclient2nix/gclient2nix.py
index 62437086a849..aeee8239daea 100755
--- a/pkgs/by-name/gc/gclient2nix/gclient2nix.py
+++ b/pkgs/by-name/gc/gclient2nix/gclient2nix.py
@@ -107,7 +107,7 @@ class Repo:
         )
 
     def flatten_repr(self) -> dict:
-        return {"fetcher": self.fetcher, "attrs": {**({"hash": self.hash} if hasattr(self, "hash") else {}), **self.args}}
+        return {"fetcher": self.fetcher, "args": {**({"hash": self.hash} if hasattr(self, "hash") else {}), **self.args}}
 
     def flatten(self, path: str) -> dict:
         out = {path: self.flatten_repr()}
