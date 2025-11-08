From: "Detegr" <Detegr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vcv-rack: 2.6.0 -> 2.6.6; add darwin support; modernize
Date: Sat, 08 Nov 2025 12:48:18 +0000
Message-ID: <332358.c3506519127@nixpkgs.nixlore.dev>
In-Reply-To: <332358@nixpkgs.nixlore.dev>
References: <332358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332358#issuecomment-3506519127
X-GitHub-Login: Detegr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To fix the #393113 issue, could you add this patch in:

```
diff --git a/pkgs/by-name/vc/vcv-rack/package.nix b/pkgs/by-name/vc/vcv-rack/package.nix
index eef5914b6510..1b5cec3918a2 100644
--- a/pkgs/by-name/vc/vcv-rack/package.nix
+++ b/pkgs/by-name/vc/vcv-rack/package.nix
@@ -208,6 +208,10 @@ stdenv.mkDerivation (finalAttrs: {
     # For some unknown reason __yield isn't available on aarch64-linux
     substituteInPlace src/engine/Engine.cpp \
       --replace-fail '__yield();' 'asm volatile("yield");'
+
+    # Patch in GLFW init hint to make initialization work correctly on Wayland
+    substituteInPlace src/window/Window.cpp \
+      --replace-fail '// Set up GLFW' 'glfwInitHint(GLFW_PLATFORM, GLFW_PLATFORM_X11);'
   ''
   + lib.optionalString stdenv.hostPlatform.isDarwin ''
     # * Set VERSION from finalAttrs to avoid build using git to determine version
```

This has also been [proposed upstream](https://github.com/VCVRack/Rack/pull/1944) but they don't accept pull requests so I think we need to patch it until they do work on Wayland support.
