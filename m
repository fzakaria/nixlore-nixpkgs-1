From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] decrease performance by a bit
Date: Tue, 06 May 2025 20:36:06 +0000
Message-ID: <404744.patch.a11eae6506c7@nixpkgs.nixlore.dev>
In-Reply-To: <404744@nixpkgs.nixlore.dev>
References: <404744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404744/commits/a11eae6506c7dd58045d1f4bf846d5adbf91b0a3
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/fixed-points.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/fixed-points.nix b/lib/fixed-points.nix
index 1de5351d95aa..c42aface0366 100644
--- a/lib/fixed-points.nix
+++ b/lib/fixed-points.nix
@@ -92,7 +92,7 @@ rec {
   fix =
     f:
     let
-      x = f x;
+      x = lib.seq (f x) f x;
     in
     x;
 
