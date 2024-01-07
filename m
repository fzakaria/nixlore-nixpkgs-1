From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alacritty-theme: fix install by packaging `*.toml` files
Date: Sun, 07 Jan 2024 11:55:17 +0000
Message-ID: <279354.patch.b294316d50d0@nixpkgs.nixlore.dev>
In-Reply-To: <279354@nixpkgs.nixlore.dev>
References: <279354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279354/commits/b294316d50d0802096c750fa2306febb35b7afd5
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change `alacritty-tmeme` fails the build in `master` as:

    $ nix build --no-link -f. -L alacritty-theme
    Running phase: unpackPhase
    unpacking source archive /nix/store/fspc2v4jrpfx30avp5aagfigq0vhy8pz-source
    source root is source/themes
    Running phase: patchPhase
    Running phase: updateAutotoolsGnuConfigScriptsPhase
    Running phase: installPhase
    install: missing file operand
    Try 'install --help' for more information.
---
 pkgs/data/themes/alacritty-theme/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/data/themes/alacritty-theme/default.nix b/pkgs/data/themes/alacritty-theme/default.nix
index ea5a426f624a..a60f42107ce4 100644
--- a/pkgs/data/themes/alacritty-theme/default.nix
+++ b/pkgs/data/themes/alacritty-theme/default.nix
@@ -22,7 +22,7 @@ stdenvNoCC.mkDerivation (self: {
   sourceRoot = "${self.src.name}/themes";
   installPhase = ''
     runHook preInstall
-    install -Dt $out *.yaml
+    install -Dt $out *.toml
     runHook postInstall
   '';
 
