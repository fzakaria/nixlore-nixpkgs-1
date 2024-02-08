From: "Kenny Strawn" <Kenny.Strawn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] Fix syntax error
Date: Thu, 08 Feb 2024 19:17:37 +0000
Message-ID: <287296.patch.dae1191efcf6@nixpkgs.nixlore.dev>
In-Reply-To: <287296@nixpkgs.nixlore.dev>
References: <287296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287296/commits/dae1191efcf6ab8015121962e832de34d33b8e1e
X-GitHub-Login: kennystrawnmusic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/nmap/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/nmap/default.nix b/pkgs/tools/security/nmap/default.nix
index 196d61c5cc10..eeaf1d46bbaa 100644
--- a/pkgs/tools/security/nmap/default.nix
+++ b/pkgs/tools/security/nmap/default.nix
@@ -38,7 +38,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     pkg-config
     pkgs.gobject-introspection
-    pkgs.(python3.withPackages(pypkgs: [
+    (pkgs.python3.withPackages(pypkgs: [
       pypkgs.pygobject3
     ]))
     wrapGAppsHook
