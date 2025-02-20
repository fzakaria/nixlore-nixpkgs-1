From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/18] openvscode-server: npm --offline
Date: Thu, 20 Feb 2025 13:08:42 +0000
Message-ID: <383648.patch.04e8c1b27c0d@nixpkgs.nixlore.dev>
In-Reply-To: <383648@nixpkgs.nixlore.dev>
References: <383648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383648/commits/04e8c1b27c0ddeeea3bab494e4b628f47a647244
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/openvscode-server/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/openvscode-server/default.nix b/pkgs/servers/openvscode-server/default.nix
index 9473b9f640cd..b49884b77212 100644
--- a/pkgs/servers/openvscode-server/default.nix
+++ b/pkgs/servers/openvscode-server/default.nix
@@ -168,7 +168,7 @@ stdenv.mkDerivation (finalAttrs: {
     ## rebuild native binaries
     + ''
       echo >&2 "Rebuilding from source in ./remote"
-      npm --prefix ./remote rebuild --build-from-source
+      npm --offline --prefix ./remote rebuild --build-from-source
     ''
     ## run postinstall scripts
     + ''
