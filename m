From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/17] nmapsi4: remove absolute path in desktop entry
Date: Mon, 14 Oct 2024 19:07:16 +0000
Message-ID: <348601.patch.52dc88dece9f@nixpkgs.nixlore.dev>
In-Reply-To: <348601@nixpkgs.nixlore.dev>
References: <348601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348601/commits/52dc88dece9f74fbc3210bad54db45eaf4475c15
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/by-name/nm/nmapsi4/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/nm/nmapsi4/package.nix b/pkgs/by-name/nm/nmapsi4/package.nix
index 682e7f1f2d12..37287dcef021 100644
--- a/pkgs/by-name/nm/nmapsi4/package.nix
+++ b/pkgs/by-name/nm/nmapsi4/package.nix
@@ -52,9 +52,7 @@ stdenv.mkDerivation rec {
 
     for f in $out/share/applications/* ; do
       substituteInPlace $f \
-        --replace Qt4                   Qt5 \
-        --replace Exec=nmapsi4          Exec=$out/bin/nmapsi4 \
-        --replace "Exec=kdesu nmapsi4" "Exec=kdesu $out/bin/nmapsi4"
+        --replace Qt4                   Qt5
     done
   '';
 
