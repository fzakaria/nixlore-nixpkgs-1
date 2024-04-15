From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Possible fix, but some other error arises again
Date: Mon, 15 Apr 2024 12:46:47 +0000
Message-ID: <304264.patch.dbc6a36ac85b@nixpkgs.nixlore.dev>
In-Reply-To: <304264@nixpkgs.nixlore.dev>
References: <304264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304264/commits/dbc6a36ac85b5155bf3ee36c0dea908bebfc27d9
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/memos/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/memos/default.nix b/pkgs/servers/memos/default.nix
index 7ad471306158..af2e3b7f1b72 100644
--- a/pkgs/servers/memos/default.nix
+++ b/pkgs/servers/memos/default.nix
@@ -13,15 +13,18 @@ let
     pname = "memos-web";
     inherit version;
 
-    src = "${src}/web";
+    src = "${src}";
 
     npmDepsHash = "sha256-uZwFgpAdD3xnXaimu5zGcKWSco4S4Z08+y1e3kPRGf4=";
 
     postPatch = ''
+      cd web
       cp ${./package-lock.json} package-lock.json
+      cp ${./package.json} package.json
     '';
 
     installPhase = ''
+      cd web
       cp -r dist $out
     '';
   };
