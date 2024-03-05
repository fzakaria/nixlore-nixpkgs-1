From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mkKdeDerivation: set the expected UTF-8 environment
Date: Tue, 05 Mar 2024 13:45:10 +0000
Message-ID: <293507.patch.5c74ce2762a3@nixpkgs.nixlore.dev>
In-Reply-To: <293507@nixpkgs.nixlore.dev>
References: <293507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293507/commits/5c74ce2762a35516409095f4534db7224bc91b8f
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/lib/mk-kde-derivation.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/kde/lib/mk-kde-derivation.nix b/pkgs/kde/lib/mk-kde-derivation.nix
index 80508eebb7d4..042c7531f07e 100644
--- a/pkgs/kde/lib/mk-kde-derivation.nix
+++ b/pkgs/kde/lib/mk-kde-derivation.nix
@@ -100,6 +100,8 @@ in
       cmakeFlags = ["-DQT_MAJOR_VERSION=6"] ++ extraCmakeFlags;
 
       separateDebugInfo = true;
+
+      env.LANG = "C.UTF-8";
     };
 
     cleanArgs = builtins.removeAttrs args [
