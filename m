From: "Adam Dinwoodie" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnucash: fix missing Gnome launcher icon
Date: Sat, 28 Sep 2024 21:34:50 +0000
Message-ID: <345187.patch.d4126cbecccf@nixpkgs.nixlore.dev>
In-Reply-To: <345187@nixpkgs.nixlore.dev>
References: <345187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345187/commits/d4126cbecccfffbfcefd5b3ce0ec085a22ca06a7
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mark the gnucash.desktop file as executable, so that the Gnome launcher application menu will automatically show it if Gnucash is installed.
---
 pkgs/by-name/gn/gnucash/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gn/gnucash/package.nix b/pkgs/by-name/gn/gnucash/package.nix
index c51fe700573f..0d38eacad34f 100644
--- a/pkgs/by-name/gn/gnucash/package.nix
+++ b/pkgs/by-name/gn/gnucash/package.nix
@@ -131,6 +131,8 @@ stdenv.mkDerivation rec {
 
     wrapProgram $out/bin/finance-quote-wrapper \
       --prefix PERL5LIB : "${with perlPackages; makeFullPerlPath [ JSONParse FinanceQuote ]}"
+
+    chmod +x $out/share/applications/gnucash.desktop
   '';
 
   passthru.updateScript = ./update.sh;
