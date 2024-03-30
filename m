From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/18] fetchFrom9Front: set meta.repository attribute
Date: Sat, 30 Mar 2024 17:50:25 +0000
Message-ID: <300286.patch.d00a62d874f8@nixpkgs.nixlore.dev>
In-Reply-To: <300286@nixpkgs.nixlore.dev>
References: <300286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300286/commits/d00a62d874f807ad6faa6c617165a78e78a1cb0c
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So that it can be "inherited" by the caller.

Set it to a list so that it can be "expanded".
---
 pkgs/build-support/fetch9front/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/fetch9front/default.nix b/pkgs/build-support/fetch9front/default.nix
index 677fee1decd7..f6fa6d29236e 100644
--- a/pkgs/build-support/fetch9front/default.nix
+++ b/pkgs/build-support/fetch9front/default.nix
@@ -29,7 +29,10 @@ lib.makeOverridable (
       passthru = {
         inherit gitRepoUrl;
       };
-    }) // passthruAttrs // { inherit name; };
+    })
+    // passthruAttrs
+    // { inherit name; }
+    // { meta.repository = [ gitRepoUrl ]; };
   in
 
   fetcher fetcherArgs // { inherit rev; }
