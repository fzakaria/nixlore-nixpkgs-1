From: "Tobias Bora" <tobias.bora@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] use buildFlags
Date: Mon, 30 Oct 2023 15:46:53 +0000
Message-ID: <264387.patch.e375765e2cb3@nixpkgs.nixlore.dev>
In-Reply-To: <264387@nixpkgs.nixlore.dev>
References: <264387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264387/commits/e375765e2cb3aae539f51b806b4213f36e66e46e
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/glaxnimate/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/applications/video/glaxnimate/default.nix b/pkgs/applications/video/glaxnimate/default.nix
index bd8e5ea8d29a..613c6e97f46e 100644
--- a/pkgs/applications/video/glaxnimate/default.nix
+++ b/pkgs/applications/video/glaxnimate/default.nix
@@ -68,9 +68,7 @@ stdenv.mkDerivation rec {
 
   # Translation needs to be separately compiled
   # https://gitlab.com/mattbas/glaxnimate/-/issues/648
-  postBuild = ''
-    make translations
-  '';
+  buildFlags = ["translations"];
   
   qtWrapperArgs = [ ''--prefix PATH : ${python3WithLibs}/bin'' ];
 
