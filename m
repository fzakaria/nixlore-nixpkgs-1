From: "willswats" <willswats@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] airshipper: add fix for wayland crash
Date: Thu, 07 Mar 2024 12:34:34 +0000
Message-ID: <294041.patch.dd294b15e4cf@nixpkgs.nixlore.dev>
In-Reply-To: <294041@nixpkgs.nixlore.dev>
References: <294041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294041/commits/dd294b15e4cfc444a97a4655c1ee49149cc53abe
X-GitHub-Login: willswats
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/airshipper/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/games/airshipper/default.nix b/pkgs/games/airshipper/default.nix
index a785d6035e41..86cc2352167a 100644
--- a/pkgs/games/airshipper/default.nix
+++ b/pkgs/games/airshipper/default.nix
@@ -103,9 +103,11 @@ rustPlatform.buildRustPackage {
         libXcursor
       ];
     in
+    # Does not open on wayland without WINIT_UNIX_BACKEND x11 https://gitlab.com/veloren/airshipper/-/issues/35
     ''
       patchelf --set-rpath "${libPath}" "$out/bin/airshipper"
       wrapProgram "$out/bin/airshipper" --set VELOREN_PATCHER "${patch}"
+      wrapProgram "$out/bin/airshipper" --set WINIT_UNIX_BACKEND x11
     '';
 
   doCheck = false;
