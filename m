From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lib/sources: use isStorePathPrefix in pathHasContext
Date: Thu, 13 Mar 2025 17:24:17 +0000
Message-ID: <389561.patch.3637beb1ae4e@nixpkgs.nixlore.dev>
In-Reply-To: <389561@nixpkgs.nixlore.dev>
References: <389561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389561/commits/3637beb1ae4e84539593f9f5745a0d27d0b09f2a
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/sources.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/sources.nix b/lib/sources.nix
index e165439998a1..69e54aa750f4 100644
--- a/lib/sources.nix
+++ b/lib/sources.nix
@@ -358,7 +358,7 @@ let
     in
     readCommitFromFile "HEAD";
 
-  pathHasContext = builtins.hasContext or (lib.hasPrefix storeDir);
+  pathHasContext = builtins.hasContext or lib.isStorePathPrefix;
 
   canCleanSource = src: src ? _isLibCleanSourceWith || !(pathHasContext (toString src));
 
