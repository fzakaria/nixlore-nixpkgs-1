From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdenlive: Unsupported video codec: libaom-av1
Date: Sun, 28 Apr 2024 23:03:07 +0000
Message-ID: <272526.c2081689243@nixpkgs.nixlore.dev>
In-Reply-To: <272526@nixpkgs.nixlore.dev>
References: <272526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272526#issuecomment-2081689243
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```patch
diff --git a/pkgs/development/libraries/mlt/default.nix b/pkgs/development/libraries/mlt/default.nix
index ded5a5990a60..2b20bbea4d62 100644
--- a/pkgs/development/libraries/mlt/default.nix
+++ b/pkgs/development/libraries/mlt/default.nix
@@ -73,7 +73,7 @@ stdenv.mkDerivation rec {
     libvorbis
     libxml2
     movit
-    opencv4
+    (opencv4.override { enableFfmpeg = false; })
     rtaudio
     rubberband
     sox
```

This fixes the issue. Maybe the best solution is updating `opencv4` to use the same `ffmpeg` as `mlt`. However this makes me think that this isn't the best solution in general.
