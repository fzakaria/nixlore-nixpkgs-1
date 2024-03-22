From: "lzszt" <github@lzszt.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] Rename executable to deej.
Date: Fri, 22 Mar 2024 22:15:40 +0000
Message-ID: <298188.patch.68e915b4445a@nixpkgs.nixlore.dev>
In-Reply-To: <298188@nixpkgs.nixlore.dev>
References: <298188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298188/commits/68e915b4445a8e0ed06aacd2b4636727b0bc252e
X-GitHub-Login: lzszt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/deej/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/de/deej/package.nix b/pkgs/by-name/de/deej/package.nix
index 4d474bee414d..b1e46a0e2a13 100644
--- a/pkgs/by-name/de/deej/package.nix
+++ b/pkgs/by-name/de/deej/package.nix
@@ -30,7 +30,7 @@ buildGoModule rec {
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ libappindicator-gtk3 webkitgtk ];
-
+postInstall = "mv $out/bin/cmd $out/bin/deej";
   meta = with lib; {
     description = "An open-source hardware volume mixer";
     longDescription = ''
