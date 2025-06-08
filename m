From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] tilix: fix build
Date: Sun, 08 Jun 2025 17:10:04 +0000
Message-ID: <415071.patch.53bc90c0b0af@nixpkgs.nixlore.dev>
In-Reply-To: <415071@nixpkgs.nixlore.dev>
References: <415071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415071/commits/53bc90c0b0af9af718080e46bf402fca92d55fe1
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tilix/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ti/tilix/package.nix b/pkgs/by-name/ti/tilix/package.nix
index 4ede51c57fcd..6c971a655f8a 100644
--- a/pkgs/by-name/ti/tilix/package.nix
+++ b/pkgs/by-name/ti/tilix/package.nix
@@ -60,6 +60,9 @@ stdenv.mkDerivation (finalAttrs: {
   postPatch = ''
     chmod +x meson_post_install.py
     patchShebangs meson_post_install.py
+    # https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=tilix
+    substituteInPlace source/gx/tilix/{prefeditor/prefdialog.d,terminal/terminal.d} \
+      --replace-fail "(Align." "(GtkAlign."
   '';
 
   passthru.tests.test = nixosTests.terminal-emulators.tilix;
