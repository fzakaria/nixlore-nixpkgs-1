From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] osu-lazer: remove unnecessary runtimeconfig.json
Date: Fri, 18 Apr 2025 19:24:05 +0000
Message-ID: <399827.patch.bedc4918c549@nixpkgs.nixlore.dev>
In-Reply-To: <399827@nixpkgs.nixlore.dev>
References: <399827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399827/commits/bedc4918c549bfaa26bb4002763fc413204bf515
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 45c3f44729e375093a85107069558ba56d937c72)
---
 pkgs/by-name/os/osu-lazer/osu.runtimeconfig.json | 9 ---------
 pkgs/by-name/os/osu-lazer/package.nix            | 1 -
 2 files changed, 10 deletions(-)
 delete mode 100644 pkgs/by-name/os/osu-lazer/osu.runtimeconfig.json

diff --git a/pkgs/by-name/os/osu-lazer/osu.runtimeconfig.json b/pkgs/by-name/os/osu-lazer/osu.runtimeconfig.json
deleted file mode 100644
index 170449ccbc02..000000000000
--- a/pkgs/by-name/os/osu-lazer/osu.runtimeconfig.json
+++ /dev/null
@@ -1,9 +0,0 @@
-{
-  "runtimeOptions": {
-    "tfm": "net8.0",
-    "framework": {
-      "name": "Microsoft.NETCore.App",
-      "version": "8.0.0"
-    }
-  }
-}
diff --git a/pkgs/by-name/os/osu-lazer/package.nix b/pkgs/by-name/os/osu-lazer/package.nix
index a17924595689..152b07c90013 100644
--- a/pkgs/by-name/os/osu-lazer/package.nix
+++ b/pkgs/by-name/os/osu-lazer/package.nix
@@ -79,7 +79,6 @@ buildDotnetModule rec {
     done
 
     ln -sft $out/lib/${pname} ${SDL2}/lib/libSDL2${stdenvNoCC.hostPlatform.extensions.sharedLibrary}
-    cp -f ${./osu.runtimeconfig.json} "$out/lib/${pname}/osu!.runtimeconfig.json"
 
     runHook postFixup
   '';
