From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] tinysparql: Mark as broken on darwin
Date: Thu, 31 Oct 2024 15:16:33 +0000
Message-ID: <352637.patch.3fd360cd72b7@nixpkgs.nixlore.dev>
In-Reply-To: <352637@nixpkgs.nixlore.dev>
References: <352637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352637/commits/3fd360cd72b747a040c98b6e8b3da384c41b3381
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is broken for one NixOS release cycle and I don't think we have darwin users using it.

https://hydra.nixos.org/job/nixpkgs/staging-next/tinysparql.aarch64-darwin
https://hydra.nixos.org/job/nixpkgs/staging-next/tinysparql.x86_64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/tracker.aarch64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/tracker.x86_64-darwin
---
 pkgs/by-name/ti/tinysparql/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ti/tinysparql/package.nix b/pkgs/by-name/ti/tinysparql/package.nix
index 82aa22d44bc7..f4d5283c91d4 100644
--- a/pkgs/by-name/ti/tinysparql/package.nix
+++ b/pkgs/by-name/ti/tinysparql/package.nix
@@ -185,5 +185,7 @@ stdenv.mkDerivation (finalAttrs: {
     license = licenses.gpl2Plus;
     platforms = platforms.unix;
     pkgConfigModules = [ "tracker-sparql-3.0" "tinysparql-3.0" ];
+    # Not before <gio/gdesktopappinfo.h> is properly conditioned.
+    broken = stdenv.hostPlatform.isDarwin;
   };
 })
