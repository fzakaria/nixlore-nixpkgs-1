From: "6t8k" <6t8k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] audacity: 3.4.1 -> 3.4.2
Date: Fri, 17 Nov 2023 16:10:50 +0000
Message-ID: <267963.c1816701593@nixpkgs.nixlore.dev>
In-Reply-To: <267963@nixpkgs.nixlore.dev>
References: <267963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267963#issuecomment-1816701593
X-GitHub-Login: 6t8k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes. I've now had time to look a bit more into it, and I believe there is something missing in https://github.com/NixOS/nixpkgs/commit/fa902960470b40a5efb1862f8e5f0d39709cd863.

```diff
diff --git a/pkgs/applications/audio/audacity/default.nix b/pkgs/applications/audio/audacity/default.nix
index 7c8c08fdc058..19b8d590a429 100644
--- a/pkgs/applications/audio/audacity/default.nix
+++ b/pkgs/applications/audio/audacity/default.nix
@@ -175,6 +175,7 @@ stdenv.mkDerivation rec {
   # - put it in the right place, it shouldn't be in "$out/audacity"
   # - Add the ffmpeg dynamic dependency
   postInstall = lib.optionalString stdenv.isLinux ''
+    gappsWrapperArgsHook
     wrapProgram "$out/bin/audacity" \
       "''${gappsWrapperArgs[@]}" \
       --prefix LD_LIBRARY_PATH : "$out/lib/audacity":${lib.makeLibraryPath [ ffmpeg_6 ]} \
```

This works on my end, even with `programs.sway.wrapperFeatures.gtk = false;`

---

Alternatively, instead of `postInstall`, the wrapping could be moved to `preFixup` or `postFixup`, as `gappsWrapperArgsHook` is called automatically as part of `preFixup`[^1].

```diff
diff --git a/pkgs/applications/audio/audacity/default.nix b/pkgs/applications/audio/audacity/default.nix
index 19b8d590a429..72f3ed47deed 100644
--- a/pkgs/applications/audio/audacity/default.nix
+++ b/pkgs/applications/audio/audacity/default.nix
@@ -174,8 +174,7 @@ stdenv.mkDerivation rec {
   # Replace audacity's wrapper, to:
   # - put it in the right place, it shouldn't be in "$out/audacity"
   # - Add the ffmpeg dynamic dependency
-  postInstall = lib.optionalString stdenv.isLinux ''
-    gappsWrapperArgsHook
+  postFixup = lib.optionalString stdenv.isLinux ''
     wrapProgram "$out/bin/audacity" \
       "''${gappsWrapperArgs[@]}" \
       --prefix LD_LIBRARY_PATH : "$out/lib/audacity":${lib.makeLibraryPath [ ffmpeg_6 ]} \
```

[^1]: https://github.com/NixOS/nixpkgs/blob/65481ecfef4dda8f8248e0428ac8c41f66cb32fc/pkgs/build-support/setup-hooks/wrap-gapps-hook/wrap-gapps-hook.sh#L37
