From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] parabolic: 2024.5.0 -> 2024.11.1
Date: Sat, 14 Dec 2024 19:10:58 +0000
Message-ID: <363469.c2543315586@nixpkgs.nixlore.dev>
In-Reply-To: <363469@nixpkgs.nixlore.dev>
References: <363469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363469#issuecomment-2543315586
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently not satisfied with the wrapping code in parabolic's package code after reviewing with `nixpkgs-hammer` and other source files that prevent double wrapping.

Change made:

```diff
diff --git a/pkgs/by-name/pa/parabolic/package.nix b/pkgs/by-name/pa/parabolic/package.nix
index c985b38d70a3..755f69d9be87 100644
--- a/pkgs/by-name/pa/parabolic/package.nix
+++ b/pkgs/by-name/pa/parabolic/package.nix
@@ -60,18 +60,16 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeFeature "UI_PLATFORM" "gnome")
   ];
 
-  runtimeDependencies = [
-    yt-dlp
-    ffmpeg
-    aria2
-  ];
-
-  dontWrapGApps = true; # prevent double wrapping
-
-  postInstall = ''
-    wrapProgram $out/bin/org.nickvision.tubeconverter \
-    "''${gappsWrapperArgs[@]}" \
-    --prefix PATH : ${lib.makeBinPath finalAttrs.runtimeDependencies}
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --prefix PATH : ${
+        lib.makeBinPath [
+          aria2
+          ffmpeg
+          yt-dlp
+        ]
+      }
+    )
   '';
 
   passthru.updateScript = nix-update-script { };
```

I believe this greatly simplifies the package code. I also removed the `runtimeDependencies` attribute because it's too overengineered when you can just override the package parameters as well as parabolic locks itself on startup if it detects even one of these programs missing.

- Also fixed licensing oopsie in libnick to gpl3Plus.
