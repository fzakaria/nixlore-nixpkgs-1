From: "Lucas Hoffmann" <lucc@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clerk: fix reference to wrapped binary in wrapper
Date: Sat, 21 Dec 2024 14:41:33 +0000
Message-ID: <367117.patch.c4f91f848f04@nixpkgs.nixlore.dev>
In-Reply-To: <367117@nixpkgs.nixlore.dev>
References: <367117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367117/commits/c4f91f848f040a7fceb05244c5a1d37f9f8eba8c
X-GitHub-Login: lucc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Due to the use of pushd/cd the reference to the wrapper binary was a
relative path.  This does not work in general as it is depending on the
working directory where the wrapper is executed.
---
 pkgs/by-name/cl/clerk/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/clerk/package.nix b/pkgs/by-name/cl/clerk/package.nix
index e9c719dbadc4..5230fa1ef975 100644
--- a/pkgs/by-name/cl/clerk/package.nix
+++ b/pkgs/by-name/cl/clerk/package.nix
@@ -74,13 +74,11 @@ stdenv.mkDerivation {
       ];
     in
     ''
-      pushd $out/bin
       for f in clerk clerk_rating_client; do
-        wrapProgram $f \
+        wrapProgram $out/bin/$f \
           --prefix PATH : "${binPath}" \
           --set PERL5LIB $PERL5LIB
       done
-      popd
     '';
 
   passthru.updateScript = unstableGitUpdater {
