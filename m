From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] types.attrTag: Remove substSubmodules
Date: Mon, 10 Jun 2024 10:25:27 +0000
Message-ID: <318756.patch.f0e9156410dc@nixpkgs.nixlore.dev>
In-Reply-To: <318756@nixpkgs.nixlore.dev>
References: <318756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318756/commits/f0e9156410dca0297742de2305543d5bae51a218
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't managed to trigger the error, and it turns out that this
method is optional.
Specifically, getSubmodules is unimplemented (and unimplementable),
the tests pass, and we seem to have good location info.
---
 lib/types.nix | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/lib/types.nix b/lib/types.nix
index 43fbed810daf..d428ea7c7d8f 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -650,15 +650,6 @@ rec {
                 };
             })
             tags;
-        substSubModules = m:
-          attrTag
-            (mapAttrs
-              (n: opt:
-                opt // {
-                  type = (opt.type or types.unspecified).substSubModules m;
-                }
-              )
-              tags);
         check = v: isAttrs v && length (attrNames v) == 1 && tags?${head (attrNames v)};
         merge = loc: defs:
           let
