From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wayland: Remove `meta.mainProgram`
Date: Sat, 17 May 2025 09:04:12 +0000
Message-ID: <407847.patch.04d53b3712b9@nixpkgs.nixlore.dev>
In-Reply-To: <407847@nixpkgs.nixlore.dev>
References: <407847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407847/commits/04d53b3712b91fea8e6b16e94d0646b1d1515781
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has been missed in 921bd99f8de553bd45be0ed298619589f2b7fee4,
when that binary has been split out into an eponymous package.
The package does not contain any executable programs any more.

(cherry picked from commit ba6e8ff3d877011ddd5cf17932990dcf93ff203d)
---
 pkgs/development/libraries/wayland/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/libraries/wayland/default.nix b/pkgs/development/libraries/wayland/default.nix
index 518fd31e2ffa..388184f03da0 100644
--- a/pkgs/development/libraries/wayland/default.nix
+++ b/pkgs/development/libraries/wayland/default.nix
@@ -105,7 +105,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = with lib; {
     description = "Core Wayland window system code and protocol";
-    mainProgram = "wayland-scanner";
     longDescription = ''
       Wayland is a project to define a protocol for a compositor to talk to its
       clients as well as a library implementation of the protocol.
