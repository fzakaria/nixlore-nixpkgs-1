From: "Timothy DeHerrera" <tim@nrdxp.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lib(doc): `filterMap` is a convenience function
Date: Sun, 30 Jun 2024 09:21:12 +0000
Message-ID: <323549.patch.78b78bdb392e@nixpkgs.nixlore.dev>
In-Reply-To: <323549@nixpkgs.nixlore.dev>
References: <323549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323549/commits/78b78bdb392efd20f2aaa7f0edff11775fd38a07
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/lists.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/lib/lists.nix b/lib/lists.nix
index f00c99293415..952d4a363544 100644
--- a/lib/lists.nix
+++ b/lib/lists.nix
@@ -406,6 +406,10 @@ rec {
   /**
     Map, removing null values.
 
+    `filterMap` is a convenience function. Use it when `null` is never a
+    valid return item; otherwise, use the more flexible `concatMap`,
+    especially in generic code.
+
     # Type
 
     ```
