From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] octave-kernel.sizedLogo: fix and enable strictDeps
Date: Sun, 13 Apr 2025 13:45:06 +0000
Message-ID: <398368.patch.16d232ef30bc@nixpkgs.nixlore.dev>
In-Reply-To: <398368@nixpkgs.nixlore.dev>
References: <398368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398368/commits/16d232ef30bcc345e42be3a3211ba8d7530a7e29
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/jupyter-kernels/octave/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/jupyter-kernels/octave/default.nix b/pkgs/applications/editors/jupyter-kernels/octave/default.nix
index 158fc967056b..74ea3d9b60f5 100644
--- a/pkgs/applications/editors/jupyter-kernels/octave/default.nix
+++ b/pkgs/applications/editors/jupyter-kernels/octave/default.nix
@@ -51,13 +51,14 @@ rec {
 
       src = octave.src;
 
-      buildInputs = [ imagemagick ];
+      nativeBuildInputs = [ imagemagick ];
+      strictDeps = true;
 
       dontConfigure = true;
       dontInstall = true;
 
       buildPhase = ''
-        convert ./libgui/src/icons/octave/128x128/logo.png -resize ${size}x${size} $out
+        magick ./libgui/src/icons/octave/128x128/logo.png -resize ${size}x${size} $out
       '';
     };
 
