From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pianoteq: refactor, bump versions
Date: Sun, 29 Dec 2024 13:05:21 +0000
Message-ID: <351222.rc1899127844@nixpkgs.nixlore.dev>
In-Reply-To: <351222.patch.c37011b656b4@nixpkgs.nixlore.dev>
References: <351222@nixpkgs.nixlore.dev> <351222.patch.c37011b656b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351222#discussion_r1899127844
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/pianoteq/default.nix b/pkgs/applications/audio/pianoteq/default.nix
> @@ -45,11 +47,9 @@ let
>        ];
>  
>        buildInputs = [
> -        (lib.getLib stdenv.cc.cc)

Is still required
```diff
diff --git a/pkgs/applications/audio/pianoteq/default.nix b/pkgs/applications/audio/pianoteq/default.nix
index 1485a82e9ae7..e218336a2235 100644
--- a/pkgs/applications/audio/pianoteq/default.nix
+++ b/pkgs/applications/audio/pianoteq/default.nix
@@ -47,6 +47,7 @@ let
       ];
 
       buildInputs = [
+        (lib.getLib stdenv.cc.cc) # libgcc_s.so.1, libstdc++.so.6
         alsa-lib # libasound.so.2
         freetype # libfreetype.so.6
         libglvnd # libGL.so.1
```
