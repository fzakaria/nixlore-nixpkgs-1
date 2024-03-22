From: "Felix Leitz" <felix.leitz92@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] Rename executable.
Date: Fri, 22 Mar 2024 22:15:41 +0000
Message-ID: <298188.patch.eabf4dfe2d4a@nixpkgs.nixlore.dev>
In-Reply-To: <298188@nixpkgs.nixlore.dev>
References: <298188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298188/commits/eabf4dfe2d4a7711abb3385d8a4a5660acbd5086
X-GitHub-Login: lzszt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/deej/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/de/deej/package.nix b/pkgs/by-name/de/deej/package.nix
index b1e46a0e2a13..0d2fc05cb955 100644
--- a/pkgs/by-name/de/deej/package.nix
+++ b/pkgs/by-name/de/deej/package.nix
@@ -30,7 +30,8 @@ buildGoModule rec {
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ libappindicator-gtk3 webkitgtk ];
-postInstall = "mv $out/bin/cmd $out/bin/deej";
+  postInstall = "mv $out/bin/cmd $out/bin/deej";
+
   meta = with lib; {
     description = "An open-source hardware volume mixer";
     longDescription = ''
@@ -44,6 +45,6 @@ postInstall = "mv $out/bin/cmd $out/bin/deej";
     maintainers = with maintainers; [ lzszt ];
     license = licenses.mit;
 
-    mainProgram = "cmd";
+    mainProgram = "deej";
   };
 }
