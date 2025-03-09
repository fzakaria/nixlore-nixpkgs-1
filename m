From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] mpvScripts.buildLua: fix `runtime-dependencies` option
Date: Sun, 09 Mar 2025 17:09:01 +0000
Message-ID: <388473.patch.15abd7c21430@nixpkgs.nixlore.dev>
In-Reply-To: <388473@nixpkgs.nixlore.dev>
References: <388473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388473/commits/15abd7c2143026aa36be664011577b63d6f13bcc
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/mpv/scripts/buildLua.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/video/mpv/scripts/buildLua.nix b/pkgs/applications/video/mpv/scripts/buildLua.nix
index 822950ffc9b7..effb1fb62c38 100644
--- a/pkgs/applications/video/mpv/scripts/buildLua.nix
+++ b/pkgs/applications/video/mpv/scripts/buildLua.nix
@@ -86,8 +86,8 @@ lib.makeOverridable (
                 "--prefix"
                 "PATH"
                 ":"
+                (lib.makeBinPath runtime-dependencies)
               ]
-              ++ (map lib.makeBinPath runtime-dependencies)
               ++ args.passthru.extraWrapperArgs or [ ];
           };
         meta =
