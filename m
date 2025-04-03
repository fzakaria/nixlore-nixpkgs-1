From: "Sam Willcocks" <sam@wlcx.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-tauri: don't fail on existing `$out` on darwin
Date: Thu, 03 Apr 2025 18:22:28 +0000
Message-ID: <395816.patch.b62e46dc597e@nixpkgs.nixlore.dev>
In-Reply-To: <395816@nixpkgs.nixlore.dev>
References: <395816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395816/commits/b62e46dc597e4b3e20152a13f94f7e785109acb4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e839b6ab5b9543b9163a8e5b070aec34e0324475)
---
 pkgs/by-name/ca/cargo-tauri/hook.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/cargo-tauri/hook.nix b/pkgs/by-name/ca/cargo-tauri/hook.nix
index a1fbdd3024f7..bc1d57f52356 100644
--- a/pkgs/by-name/ca/cargo-tauri/hook.nix
+++ b/pkgs/by-name/ca/cargo-tauri/hook.nix
@@ -37,7 +37,7 @@ makeSetupHook {
     installScript =
       {
         darwin = ''
-          mkdir $out
+          mkdir -p $out
           mv "$targetDir"/bundle/macos $out/Applications
         '';
 
