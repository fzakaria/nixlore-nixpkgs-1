From: "Toboi" <toboi@toboidev.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] raysession: fix ray-jackpatch
Date: Fri, 21 Mar 2025 21:39:57 +0000
Message-ID: <391956.patch.90d5da07f356@nixpkgs.nixlore.dev>
In-Reply-To: <391956@nixpkgs.nixlore.dev>
References: <391956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391956/commits/90d5da07f356a6b3d42acbd13c2b292cc245daab
X-GitHub-Login: Toboi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ray-jackpatch.py loads main_loop.py, but that was being replaced with a
wrapper, which couldn't be loaded correctly by python. Removing the
executable bit avoids it getting wrapped.
---
 pkgs/applications/audio/raysession/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/audio/raysession/default.nix b/pkgs/applications/audio/raysession/default.nix
index fba0126b2819..38c6b78d72d7 100644
--- a/pkgs/applications/audio/raysession/default.nix
+++ b/pkgs/applications/audio/raysession/default.nix
@@ -24,6 +24,7 @@ buildPythonApplication rec {
     substituteInPlace Makefile --replace '$(DESTDIR)/' '$(DESTDIR)$(PREFIX)/'
     # Do not wrap an importable module with a shell script.
     chmod -x src/daemon/desktops_memory.py
+    chmod -x src/clients/jackpatch/main_loop.py
   '';
 
   format = "other";
