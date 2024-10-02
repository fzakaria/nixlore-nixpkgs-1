From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] geant4: disable OGLX frontend by default on darwin
Date: Wed, 02 Oct 2024 22:38:40 +0000
Message-ID: <346021.patch.b7390859cef6@nixpkgs.nixlore.dev>
In-Reply-To: <346021@nixpkgs.nixlore.dev>
References: <346021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346021/commits/b7390859cef6efff4b788a051747dd6ec092b309
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This requires linking to Gallium, which seems to fail downstream:
```
ERROR: failed to load libFOO.dylib: dlopen(libFOO.dylib, 5): Library not loaded: @rpath/libgallium-24.2.2.dylib
  Referenced from: /nix/store/cnschgva12mp3cklach4c0jcvcghxy1h-mesa-24.2.2/lib/libGL.1.dylib
  Reason: image not found
```

It also appears to break the native OpenGL/Qt backend.
---
 pkgs/development/libraries/physics/geant4/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/physics/geant4/default.nix b/pkgs/development/libraries/physics/geant4/default.nix
index 128d7391fc4a..31e76793ec01 100644
--- a/pkgs/development/libraries/physics/geant4/default.nix
+++ b/pkgs/development/libraries/physics/geant4/default.nix
@@ -4,7 +4,7 @@
 , enableQt             ? enableQT
 , enableXM             ? false
 , libGLX
-, enableOpenGLX11      ? !libGLX.meta.broken
+, enableOpenGLX11      ? !stdenv.isDarwin
 , enablePython         ? false
 , enableRaytracerX11   ? false
 
