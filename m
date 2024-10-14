From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/17] imv: remove absolute path in desktop entry
Date: Mon, 14 Oct 2024 19:07:06 +0000
Message-ID: <348601.patch.0f8a593cd2ac@nixpkgs.nixlore.dev>
In-Reply-To: <348601@nixpkgs.nixlore.dev>
References: <348601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348601/commits/0f8a593cd2ac99af04ca1457ec0de9c6cbc5b4b6
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/by-name/im/imv/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/im/imv/package.nix b/pkgs/by-name/im/imv/package.nix
index 178bdfcae3fb..70a1eb09dd68 100644
--- a/pkgs/by-name/im/imv/package.nix
+++ b/pkgs/by-name/im/imv/package.nix
@@ -101,8 +101,6 @@ stdenv.mkDerivation rec {
     ++ builtins.map (b: backends."${b}") withBackends;
 
   postInstall = ''
-    # fix the executable path and install the desktop item
-    substituteInPlace ../files/imv.desktop --replace "imv %F" "$out/bin/imv %F"
     install -Dm644 ../files/imv.desktop $out/share/applications/
   '';
 
