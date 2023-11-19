From: "Marc Jakobi" <marc.jakobi@tiko.energy>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wrapNeovimUnstable: add appName option
Date: Sun, 19 Nov 2023 00:37:13 +0000
Message-ID: <268412.patch.1995ef6b50c3@nixpkgs.nixlore.dev>
In-Reply-To: <268412@nixpkgs.nixlore.dev>
References: <268412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268412/commits/1995ef6b50c343c0b1d1ccb8a371d6351ce1f7f3
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/neovim/wrapper.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/neovim/wrapper.nix b/pkgs/applications/editors/neovim/wrapper.nix
index d61a2fe5e5a8..3393525a0c13 100644
--- a/pkgs/applications/editors/neovim/wrapper.nix
+++ b/pkgs/applications/editors/neovim/wrapper.nix
@@ -14,7 +14,9 @@ neovim-unwrapped:
 
 let
   wrapper = {
-      extraName ? ""
+    # NVIM_APPNAME. If set, an alias is created.
+      appName ? null
+    , extraName ? if appName == null then "" else appName
     # should contain all args but the binary. Can be either a string or list
     , wrapperArgs ? []
     # a limited RC script used only to generate the manifest for remote plugins
@@ -66,6 +68,7 @@ let
     finalMakeWrapperArgs =
       [ "${neovim-unwrapped}/bin/nvim" "${placeholder "out"}/bin/nvim" ]
       ++ [ "--set" "NVIM_SYSTEM_RPLUGIN_MANIFEST" "${placeholder "out"}/rplugin.vim" ]
+      ++ lib.optionals (appName != null) [ "--set" "NVIM_APPNAME" appName ]
       ++ lib.optionals wrapRc [ "--add-flags" "-u ${writeText "init.vim" neovimRcContent}" ]
       ++ commonWrapperArgs
       ;
@@ -110,6 +113,9 @@ let
       + lib.optionalString finalAttrs.viAlias ''
         ln -s $out/bin/nvim $out/bin/vi
       ''
+      + lib.optionalString (appName != null) ''
+        ln -s $out/bin/nvim $out/bin/${appName}
+      ''
       + lib.optionalString (manifestRc != null) (let
         manifestWrapperArgs =
           [ "${neovim-unwrapped}/bin/nvim" "${placeholder "out"}/bin/nvim-wrapper" ] ++ commonWrapperArgs;
