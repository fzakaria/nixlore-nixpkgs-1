From: "a-kenji" <aks.kenji@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cosmic-workspaces-epoch: install assets
Date: Wed, 07 Aug 2024 18:14:47 +0000
Message-ID: <333052.patch.d1421191fb53@nixpkgs.nixlore.dev>
In-Reply-To: <333052@nixpkgs.nixlore.dev>
References: <333052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333052/commits/d1421191fb533f8311b0e9e4a1941904f34dec64
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosmic-workspaces-epoch/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/co/cosmic-workspaces-epoch/package.nix b/pkgs/by-name/co/cosmic-workspaces-epoch/package.nix
index 1526f67e8d23..b0fd28563c40 100644
--- a/pkgs/by-name/co/cosmic-workspaces-epoch/package.nix
+++ b/pkgs/by-name/co/cosmic-workspaces-epoch/package.nix
@@ -45,6 +45,12 @@ rustPlatform.buildRustPackage rec {
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ libxkbcommon libinput libglvnd mesa udev wayland ];
 
+  postInstall = ''
+    mkdir -p $out/share/{applications,icons/hicolor/scalable/apps}
+    cp data/*.desktop $out/share/applications/
+    cp data/*.svg $out/share/icons/hicolor/scalable/apps/
+  '';
+
   # Force linking to libEGL, which is always dlopen()ed, and to
   # libwayland-client, which is always dlopen()ed except by the
   # obscure winit backend.
