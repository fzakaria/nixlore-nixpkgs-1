From: "Sander" <hey@sandydoo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] bun: run post hooks after patchelf
Date: Fri, 22 Nov 2024 16:54:44 +0000
Message-ID: <358195.patch.a5d52b7a45df@nixpkgs.nixlore.dev>
In-Reply-To: <358195@nixpkgs.nixlore.dev>
References: <358195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358195/commits/a5d52b7a45dfa3a1ef20b5edfd5c92a1f7fbfc33
X-GitHub-Login: sandydoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/bun/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/bu/bun/package.nix b/pkgs/by-name/bu/bun/package.nix
index e3bb543c8d3d..eb5b74d6a9e3 100644
--- a/pkgs/by-name/bu/bun/package.nix
+++ b/pkgs/by-name/bu/bun/package.nix
@@ -35,7 +35,8 @@ stdenvNoCC.mkDerivation rec {
     runHook postInstall
   '';
 
-  postInstall =
+  postPhases = [ "postPatchelf"];
+  postPatchelf =
     lib.optionalString stdenvNoCC.hostPlatform.isDarwin ''
       wrapProgram $out/bin/bun \
         --prefix DYLD_LIBRARY_PATH : ${lib.makeLibraryPath [ darwin.ICU ]}
