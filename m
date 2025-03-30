From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] pkgsStatic.stdenv: fix eval on darwin
Date: Sun, 30 Mar 2025 06:27:33 +0000
Message-ID: <394539.patch.57b892386507@nixpkgs.nixlore.dev>
In-Reply-To: <394539@nixpkgs.nixlore.dev>
References: <394539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394539/commits/57b892386507cd39c59100b2d8f80708e7073242
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/adapters.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
index 54527f841242..34198cff65d9 100644
--- a/pkgs/stdenv/adapters.nix
+++ b/pkgs/stdenv/adapters.nix
@@ -198,7 +198,8 @@ rec {
             {
               env = prevAttrs.env // {
                 NIX_CFLAGS_LINK =
-                  toString args.env.NIX_CFLAGS_LINK + lib.optionalString (stdenv.cc.isGNU or false) " -static-libgcc";
+                  toString (args.env.NIX_CFLAGS_LINK or "")
+                  + lib.optionalString (stdenv.cc.isGNU or false) " -static-libgcc";
               };
             }
           else
