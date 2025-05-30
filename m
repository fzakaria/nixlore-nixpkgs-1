From: "Mio" <mio@mio19.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] podman-desktop: add darwin to platforms
Date: Fri, 30 May 2025 10:46:24 +0000
Message-ID: <412303.patch.6e5e4700c55e@nixpkgs.nixlore.dev>
In-Reply-To: <412303@nixpkgs.nixlore.dev>
References: <412303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412303/commits/6e5e4700c55edc1b7b370f2d9b28ed193db98153
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

podman-desktop builds and runs on my darwin device
---
 pkgs/by-name/po/podman-desktop/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/po/podman-desktop/package.nix b/pkgs/by-name/po/podman-desktop/package.nix
index 127b683dece6..c2f164fa2855 100644
--- a/pkgs/by-name/po/podman-desktop/package.nix
+++ b/pkgs/by-name/po/podman-desktop/package.nix
@@ -151,7 +151,7 @@ stdenv.mkDerivation (finalAttrs: {
       booxter
       panda2134
     ];
-    inherit (electron.meta) platforms;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
     mainProgram = "podman-desktop";
   };
 })
