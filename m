From: "purepani" <pani0028@umn.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] jellyfin: Moves to build-time lockfile generation
Date: Mon, 27 May 2024 03:08:54 +0000
Message-ID: <314990.patch.5987390eff68@nixpkgs.nixlore.dev>
In-Reply-To: <314990@nixpkgs.nixlore.dev>
References: <314990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314990/commits/5987390eff68c871d6304a36c914d654dcba24f4
X-GitHub-Login: purepani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jellyfin/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/je/jellyfin/package.nix b/pkgs/by-name/je/jellyfin/package.nix
index ecf1c6bda792..129def611366 100644
--- a/pkgs/by-name/je/jellyfin/package.nix
+++ b/pkgs/by-name/je/jellyfin/package.nix
@@ -25,8 +25,8 @@ buildDotnetModule rec {
   propagatedBuildInputs = [ sqlite ];
 
   projectFile = "Jellyfin.Server/Jellyfin.Server.csproj";
+  nugetSha256 = "sha256-riWeRMwcn6D8wFpgQD02Cs7/RrP6Y99lM8bH6hM7lco=";
   executables = [ "jellyfin" ];
-  nugetDeps = ./nuget-deps.nix;
   runtimeDeps = [
     jellyfin-ffmpeg
     fontconfig
