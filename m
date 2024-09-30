From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] stdoutisatty: use `lib.getExe` in tests
Date: Mon, 30 Sep 2024 17:40:07 +0000
Message-ID: <345558.patch.985c8988c34b@nixpkgs.nixlore.dev>
In-Reply-To: <345558@nixpkgs.nixlore.dev>
References: <345558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345558/commits/985c8988c34b6648ea56dde58c208dfb6c8a34fd
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Nick Cao <nickcao@nichi.co>
---
 pkgs/by-name/st/stdoutisatty/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/st/stdoutisatty/package.nix b/pkgs/by-name/st/stdoutisatty/package.nix
index 621364f1bd40..de1e621ac3ed 100644
--- a/pkgs/by-name/st/stdoutisatty/package.nix
+++ b/pkgs/by-name/st/stdoutisatty/package.nix
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
         color_auto=$(ls -1 --color=auto)
         color_always=$(ls -1 --color=always)
 
-        ${finalAttrs.finalPackage}/bin/${finalAttrs.meta.mainProgram} \
+        ${lib.getExe finalAttrs.finalPackage} \
           ls -1 --color=auto > $out
 
         [[ "$(cat $out)" == "$color_always" ]]
