From: "i-can-not-program" <i-can-not-program@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprlandPlugins.hyprslidr: init at 0-unstable-2025-05-16
Date: Sat, 24 May 2025 04:38:41 +0000
Message-ID: <407819.rc2105702027@nixpkgs.nixlore.dev>
In-Reply-To: <407819.patch.8d588f5f5cee@nixpkgs.nixlore.dev>
References: <407819@nixpkgs.nixlore.dev> <407819.patch.8d588f5f5cee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407819#discussion_r2105702027
X-GitHub-Login: i-can-not-program
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprslidr.nix b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprslidr.nix
> @@ -0,0 +1,37 @@
> [...]
> +    hash = "sha256-TTxBjRYyI/JsmrFCAz0UNrpKbLxGm6SQvPj8LrDSKvI=";
> +  };
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/lib
> +    mv ./hyprslidr.so $out/lib/hyprslidr.so

to match other plugins, expected by home-manager module
```suggestion
    mv ./hyprslidr.so $out/lib/libhyprslidr.so
```
This patch seems to make it load:
```diff
diff --git a/src/Slider.cpp b/src/Slider.cpp
index 78fb8a1..2567403 100644
--- a/src/Slider.cpp
+++ b/src/Slider.cpp
@@ -48,6 +48,11 @@ void WinStack::focusWindow(PHLWINDOW w) {
     }
 }
 
+bool WinStack::toggleFullscreenActiveWindow() {
+    g_pCompositor->setWindowFullscreenInternal(stack[act_idx], FSMODE_FULLSCREEN);
+    return stack[act_idx]->isFullscreen();
+}
+
 bool WinStack::isFullscreenActiveWindow() {
     return stack[act_idx]->isFullscreen();
 }
```
