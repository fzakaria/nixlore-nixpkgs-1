From: "Euan Kemp" <euank@euank.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgs/anki: add qtsvg to inputs to fix anki theme
Date: Mon, 11 Dec 2023 15:04:27 +0000
Message-ID: <273566.patch.a1c4054f735a@nixpkgs.nixlore.dev>
In-Reply-To: <273566@nixpkgs.nixlore.dev>
References: <273566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273566/commits/a1c4054f735a2c4dc4c29e5dd9807bc0c35afdb6
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes #248357

It turns out the checkmark and so on are svg images, and without qtsvg,
they don't render right, making the preferences panel appear broken.

This seems to fix it for me!

Shoutout to antecrescent for the fix! https://github.com/NixOS/nixpkgs/issues/248357#issuecomment-1850020525
---
 pkgs/games/anki/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/anki/default.nix b/pkgs/games/anki/default.nix
index 90f2ee9e53bf..158531172bd8 100644
--- a/pkgs/games/anki/default.nix
+++ b/pkgs/games/anki/default.nix
@@ -150,6 +150,7 @@ python3.pkgs.buildPythonApplication {
 
   buildInputs = [
     qt6.qtbase
+    qt6.qtsvg
   ] ++ lib.optional stdenv.isLinux qt6.qtwayland;
 
   propagatedBuildInputs = with python3.pkgs; [
