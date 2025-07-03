From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] olympus: make env var set in wrapper overridable
Date: Thu, 03 Jul 2025 21:03:16 +0000
Message-ID: <422215.patch.97ca333cedf5@nixpkgs.nixlore.dev>
In-Reply-To: <422215@nixpkgs.nixlore.dev>
References: <422215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422215/commits/97ca333cedf54ae273af783232a4a91b42abe7b5
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ol/olympus/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ol/olympus/package.nix b/pkgs/by-name/ol/olympus/package.nix
index fa840d091ed8..26943f05636a 100644
--- a/pkgs/by-name/ol/olympus/package.nix
+++ b/pkgs/by-name/ol/olympus/package.nix
@@ -63,9 +63,9 @@ symlinkJoin {
 
   postBuild = ''
     wrapProgram $out/bin/olympus \
-      --set OLYMPUS_CELESTE_WRAPPER "${wrapper-to-env celesteWrapper}" \
-      --set OLYMPUS_LOENN_WRAPPER "${wrapper-to-env loennWrapper}"  \
-      --set OLYMPUS_MINIINSTALLER_WRAPPER "${miniinstaller-wrapper}" \
-      --set OLYMPUS_SKIP_SCHEME_HANDLER_CHECK "${if skipHandlerCheck then "1" else "0"}"
+      --set-default OLYMPUS_CELESTE_WRAPPER "${wrapper-to-env celesteWrapper}" \
+      --set-default OLYMPUS_LOENN_WRAPPER "${wrapper-to-env loennWrapper}"  \
+      --set-default OLYMPUS_MINIINSTALLER_WRAPPER "${miniinstaller-wrapper}" \
+      --set-default OLYMPUS_SKIP_SCHEME_HANDLER_CHECK "${if skipHandlerCheck then "1" else "0"}"
   '';
 }
