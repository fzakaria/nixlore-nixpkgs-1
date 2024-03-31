From: "Vladimir Panteleev" <git@cy.md>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] snipes: mark as broken on Darwin
Date: Sun, 31 Mar 2024 10:50:06 +0000
Message-ID: <300456.patch.ff2abcc9b797@nixpkgs.nixlore.dev>
In-Reply-To: <300456@nixpkgs.nixlore.dev>
References: <300456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300456/commits/ff2abcc9b7972092587889265b44b51b3de79120
X-GitHub-Login: CyberShadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/snipes/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/snipes/default.nix b/pkgs/games/snipes/default.nix
index 8eb140de0910..f978a1b71d7b 100644
--- a/pkgs/games/snipes/default.nix
+++ b/pkgs/games/snipes/default.nix
@@ -42,5 +42,6 @@ in stdenv.mkDerivation {
     homepage    = "https://www.vogons.org/viewtopic.php?f=7&t=49073";
     license     = licenses.free; # This reverse-engineered source code is released with the original authors' permission.
     maintainers = with maintainers; [ peterhoeg cybershadow ];
+    broken      = stdenv.isDarwin; # not supported upstream - https://github.com/Davidebyzero/Snipes/issues/8#issuecomment-433720046
   };
 }
