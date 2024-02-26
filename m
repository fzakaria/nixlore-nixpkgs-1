From: "Massimo Gengarelli" <massimo.gengarelli@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fixup! onedriver: fix systemd service (closes #291608)
Date: Mon, 26 Feb 2024 19:17:41 +0000
Message-ID: <291642.patch.baf6a41e9f56@nixpkgs.nixlore.dev>
In-Reply-To: <291642@nixpkgs.nixlore.dev>
References: <291642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291642/commits/baf6a41e9f56f5f9b2909d1ee03a9a463725e553
X-GitHub-Login: massix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/onedriver/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/on/onedriver/package.nix b/pkgs/by-name/on/onedriver/package.nix
index 967206b5986e..348f4b658b4c 100644
--- a/pkgs/by-name/on/onedriver/package.nix
+++ b/pkgs/by-name/on/onedriver/package.nix
@@ -7,6 +7,7 @@
 , fuse
 , installShellFiles
 , wrapGAppsHook
+, wrapperDir ? "/run/wrappers/bin"
 }:
 let
   pname = "onedriver";
@@ -51,7 +52,7 @@ buildGoModule {
 
     substituteInPlace $out/lib/systemd/user/onedriver@.service \
       --replace "/usr/bin/onedriver" "$out/bin/onedriver" \
-      --replace "/usr/bin/fusermount" "${fuse}/bin/fusermount"
+      --replace "/usr/bin/fusermount" "${wrapperDir}/fusermount"
   '';
 
   meta = with lib; {
