From: "Dmitry Ivankov" <boltzmannrain@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gdl: suppress gcc14 warning
Date: Sun, 04 May 2025 20:02:43 +0000
Message-ID: <404197.patch.566c0f9568f2@nixpkgs.nixlore.dev>
In-Reply-To: <404197@nixpkgs.nixlore.dev>
References: <404197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404197/commits/566c0f9568f22503b4b1988cb5a236e6526121f9
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/Archive/gdl/-/issues/9

A patch is also listed there but not clear if it is accepted upstream
yet, disabling warning is probably safer.

`gdl` is dependency of `gpx-viewer` which gets fixed by this change,
and the app starts ok.

Failure log example
https://hydra.nixos.org/build/294736426/nixlog/2

ZHF: #403336
---
 pkgs/by-name/gd/gdl/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/gd/gdl/package.nix b/pkgs/by-name/gd/gdl/package.nix
index 69c8f5736820..7303307baa49 100644
--- a/pkgs/by-name/gd/gdl/package.nix
+++ b/pkgs/by-name/gd/gdl/package.nix
@@ -18,6 +18,11 @@ stdenv.mkDerivation rec {
     sha256 = "NkHU/WadHhgYrv88+f+3iH/Fw2eFC3jCjHdeukq2pVU=";
   };
 
+  env = lib.optionalAttrs stdenv.cc.isGNU {
+    # https://gitlab.gnome.org/Archive/gdl/-/issues/9
+    NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";
+  };
+
   nativeBuildInputs = [
     pkg-config
     intltool
